"""Оркестрация валидации: определение типа СЭМД, XSD, schematron."""

from __future__ import annotations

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

    @property
    def ok(self) -> bool:
        return (not self.parse_error and not self.xsd_errors
                and not self.sch_failures)


_schema_cache: dict = {}
_schema_lock = threading.Lock()


def _schema_for(doc_type: str):
    # XMLSchema/lxml не потокобезопасны — кэш на поток
    local = getattr(_thread_schemas, "cache", None)
    if local is None:
        local = _thread_schemas.cache = {}
    if doc_type not in local:
        with _schema_lock:
            if doc_type not in _schema_cache:
                xsd_path = DATA_DIR / doc_type / "xsd" / "CDA.xsd"
                with open(xsd_path, "rb") as f:
                    schema_doc = etree.parse(f)
                _schema_cache[doc_type] = etree.XMLSchema(schema_doc)
        local[doc_type] = _schema_cache[doc_type]
    return local[doc_type]


_thread_schemas = threading.local()


_schematron_cache: dict = {}


def _schematron_for(doc_type: str):
    if doc_type not in _schematron_cache:
        sch_path = DATA_DIR / doc_type / "schematron" / f"{doc_type}.sch"
        _schematron_cache[doc_type] = sch_mod.Schematron.load(sch_path)
    return _schematron_cache[doc_type]


def detect_type(root) -> tuple[str | None, str]:
    """Определяет вид СЭМД по templateId или коду документа."""
    for tpl in root.iter(f"{{{CDA_NS}}}templateId"):
        root_attr = (tpl.get("root") or "").strip()
        for code, info in SEMDS.items():
            if root_attr == info["template_id"]:
                return code, "templateId"
    for code_el in root.iter(f"{{{CDA_NS}}}code"):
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
        if not schema.validate(tree):
            for error in schema.error_log:
                result.xsd_errors.append(XsdError(
                    line=error.line,
                    message=error.message))

    if use_schematron:
        sch = _schematron_for(result.doc_type)
        failures, stats = sch_mod.run(
            root, sch, max_failures=max_schematron_failures)
        result.sch_failures = failures
        result.sch_stats = stats

    if not use_xsd:
        result.skipped.append("xsd")
    if not use_schematron:
        result.skipped.append("schematron")
    return result
