"""Оркестрация валидации: определение типа СЭМД, XSD, schematron."""

from __future__ import annotations

import json
import threading
from dataclasses import dataclass, field
from pathlib import Path

from lxml import etree

from . import SEMDS, schematron as sch_mod
from . import xpath_engine

DATA_DIR = Path(__file__).parent / "data"
CDA_NS = xpath_engine.CDA_NS


@dataclass
class XsdError:
    line: int | None
    message: str


@dataclass
class FileResult:
    path: str
    parse_error: str | None = None
    doc_type: str | None = None          # "262" | "282" | None
    doc_type_source: str = ""            # "templateId" | "code" | "--type"
    xsd_errors: list = field(default_factory=list)   # list[XsdError]
    sch_failures: list = field(default_factory=list)  # list[Failure]
    sch_stats: dict = field(default_factory=dict)
    skipped: list = field(default_factory=list)      # что не проверяли
    coverage_errors: int = 0                          # правил не удалось вычислить

    @property
    def ok(self) -> bool:
        """Нет критичных нарушений (XSD и обязательные правила)."""
        return (not self.parse_error and not self.xsd_errors
                and not self.critical_failures)

    @property
    def coverage_ok(self) -> bool:
        """True, если движок вычислил все правила (нет пропусков)."""
        return self.coverage_errors == 0

    @property
    def non_mandatory_failures(self) -> list:
        return [f for f in self.sch_failures if not f.mandatory]

    @property
    def critical_failures(self) -> list:
        return [f for f in self.sch_failures if f.mandatory]

    @property
    def warning_failures(self) -> list:
        return self.non_mandatory_failures

    @property
    def status(self) -> str:
        """valid | valid_with_warnings | invalid | incomplete."""
        if self.parse_error or self.xsd_errors or self.critical_failures:
            return "invalid"
        if not self.coverage_ok:
            return "incomplete"
        if self.warning_failures:
            return "valid_with_warnings"
        return "valid"

    @property
    def registration_missed_failures(self) -> list:
        return [f for f in self.sch_failures if f.registration_missed]

    @property
    def flagged_failures(self) -> list:
        if flag_policy() == "journal_only":
            return self.registration_missed_failures
        out, seen = [], set()
        for f in self.non_mandatory_failures + self.registration_missed_failures:
            if f.assert_index not in seen:
                seen.add(f.assert_index)
                out.append(f)
        return out


_schema_cache: dict = {}
_schema_lock = threading.Lock()
_validate_lock = threading.Lock()


def _schema_for(doc_type: str):
    with _schema_lock:
        schema = _schema_cache.get(doc_type)
        if schema is None:
            xsd_path = DATA_DIR / doc_type / "xsd" / "CDA.xsd"
            with open(xsd_path, "rb") as f:
                schema_doc = etree.parse(f)
            schema = etree.XMLSchema(schema_doc)
            _schema_cache[doc_type] = schema
    return schema


def _xsd_errors(schema, tree) -> list:
    # XMLSchema и его error_log не потокобезопасны: validate и чтение
    # журнала выполняются под одним локом.
    with _validate_lock:
        valid = schema.validate(tree)
        if valid:
            return []
        return [XsdError(line=e.line, message=e.message)
                for e in schema.error_log]


_schematron_cache: dict = {}
_schematron_lock = threading.Lock()


def _schematron_for(doc_type: str):
    with _schematron_lock:
        sch = _schematron_cache.get(doc_type)
        if sch is None:
            sch_path = DATA_DIR / doc_type / "schematron" / f"{doc_type}.sch"
            sch = sch_mod.Schematron.load(sch_path)
            _schematron_cache[doc_type] = sch
    return sch


_OBSERVATIONS = DATA_DIR / "registration_observations.json"
_observations_lock = threading.Lock()
_observations_cache = {"mtime": None, "items": (),
                       "policy": "mandatory_only"}


_MANDATORY_CARDINALITY = ("[1..1]", "[1..*]")


def _is_mandatory(message: str) -> bool:
    """Обязательность по формулировке руководства.

    «ОБЯЗАН…», «ДОЛЖЕН содержать/иметь…», кардинальность [1..1]/[1..*].
    Запреты («не должен иметь») и «МОЖЕТ содержать» не считаются.
    """
    text = " ".join(message.lower().split())
    if "не должен" in text or "не должна" in text or "не должны" in text:
        return False
    if "обязан" in text:
        return True
    for phrase in ("должен содержать", "должна содержать",
                   "должны содержать", "должен иметь",
                   "должна иметь", "должны иметь"):
        if phrase in text:
            return True
    return any(card in text for card in _MANDATORY_CARDINALITY)


def _observations_config() -> tuple:
    """(policy, observations) из журнала наблюдений.

    Список ведётся по журналу наблюдений (registration_observations.json),
    это не официальный перечень проверок. Файл перечитывается при
    изменении mtime, чтобы правка не требовала перезапуска сервиса.
    """
    try:
        mtime = _OBSERVATIONS.stat().st_mtime
    except OSError:
        return _observations_cache["policy"], _observations_cache["items"]
    with _observations_lock:
        if _observations_cache["mtime"] == mtime:
            return (_observations_cache["policy"],
                    _observations_cache["items"])
        try:
            payload = json.loads(_OBSERVATIONS.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            return (_observations_cache["policy"],
                    _observations_cache["items"])
        policy = payload.get("policy") or "mandatory_only"
        items = []
        for item in (payload.get("observations")
                     or payload.get("gaps") or []):
            rule_id = (item.get("rule_id") or "").strip()
            if rule_id:
                items.append((rule_id, item.get("message_contains") or ""))
        _observations_cache["mtime"] = mtime
        _observations_cache["items"] = tuple(items)
        _observations_cache["policy"] = policy
        return policy, _observations_cache["items"]


def registration_observations() -> tuple:
    return _observations_config()[1]


def flag_policy() -> str:
    return _observations_config()[0]


def _classify_failures(failures) -> None:
    observations = registration_observations()
    for f in failures:
        f.mandatory = _is_mandatory(f.message)
        for rule_id, needle in observations:
            if f.rule_id == rule_id and (not needle or needle in f.message):
                f.registration_missed = True
                break


def detect_type(root) -> tuple[str | None, str]:
    """Определяет вид СЭМД по templateId или коду документа."""
    for tpl in root.iter(f"{{{CDA_NS}}}templateId"):
        root_attr = (tpl.get("root") or "").strip()
        for code, info in SEMDS.items():
            if root_attr == info["template_id"]:
                return code, "templateId"
    code_el = root.find(f"{{{CDA_NS}}}code")
    if code_el is not None:
        code_attr = (code_el.get("code") or "").strip()
        if code_attr in SEMDS:
            return code_attr, "code"
    return None, ""


def validate_file(path: str | Path,
                  doc_type: str | None = None,
                  use_xsd: bool = True,
                  use_schematron: bool = True,
                  max_schematron_failures: int | None = None) -> FileResult:
    path = str(path)
    result = FileResult(path=path)

    try:
        parser = etree.XMLParser(resolve_entities=False, no_network=True)
        tree = etree.parse(path, parser)
    except etree.XMLSyntaxError as e:
        result.parse_error = f"ошибка разбора XML: {e}"
        return result
    except OSError as e:
        result.parse_error = f"не удалось прочитать файл: {e}"
        return result

    root = tree.getroot()
    if root.tag != f"{{{CDA_NS}}}ClinicalDocument":
        result.parse_error = (
            "корневой элемент не ClinicalDocument "
            f"({root.tag}) — файл не похож на СЭМД")
        return result

    if doc_type:
        result.doc_type = doc_type
        result.doc_type_source = "--type"
    else:
        detected, source = detect_type(root)
        result.doc_type = detected
        result.doc_type_source = source
        if not detected:
            result.parse_error = (
                "не удалось определить вид СЭМД: нет узнаваемого "
                "templateId (1.2.643.5.1.13.13.15.123.1 / ...134.1) "
                "и кода документа (262/282)")
            return result

    if use_xsd:
        schema = _schema_for(result.doc_type)
        result.xsd_errors = _xsd_errors(schema, tree)

    if use_schematron:
        sch = _schematron_for(result.doc_type)
        failures, stats = sch_mod.run(
            root, sch, max_failures=max_schematron_failures)
        result.sch_failures = failures
        result.sch_stats = stats
        result.coverage_errors = (stats["parse_errors"]
                                  + stats["assert_errors"])
        _classify_failures(failures)

    if not use_xsd:
        result.skipped.append("xsd")
    if not use_schematron:
        result.skipped.append("schematron")
    return result
