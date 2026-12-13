"""Форматы отчётов: text, json, sarif (GitHub code scanning)."""

from __future__ import annotations

import json
from urllib.parse import quote

from . import __version__


REPO_URL = "https://github.com/iamrasch/semd-validator"


def _uri(path: str) -> str:
    """SARIF artifactLocation.uri: прямой слэш и percent-encoding."""
    return quote(str(path).replace("\\", "/"), safe="/")


def _labels(f) -> str:
    if f.registration_missed:
        return " (пропущено при регистрации)"
    if not f.mandatory:
        return " (не обязательность)"
    return ""


def _refs(items, max_items=None) -> str:
    shown = items if max_items is None else items[:max_items]
    return ", ".join(
        f"#{f.assert_index}" + (f" [{f.rule_id}]" if f.rule_id else "")
        for f in shown)


def render_text(results, show_stats: bool = False, max_failures: int = 50,
                flagged_only: bool = False) -> str:
    lines = []
    max_xsd = 50
    for r in results:
        lines.append(f"== {r.path}")
        if r.parse_error:
            lines.append(f"  ОШИБКА: {r.parse_error}")
            continue
        type_name = f"СЭМД {r.doc_type}"
        if r.doc_type_source:
            type_name += f" (определено по {r.doc_type_source})"
        lines.append(f"  {type_name}")
        verdict = {
            "valid": "Соответствует",
            "valid_with_warnings": (
                f"Соответствует, некритичных замечаний — "
                f"{len(r.warning_failures)}"),
            "invalid": "Не соответствует",
            "incomplete": "Проверено не полностью",
        }.get(r.status, r.status)
        lines.append(f"  {verdict}")
        if not flagged_only:
            if r.xsd_errors:
                lines.append(f"  XSD: нарушений — {len(r.xsd_errors)}")
                for err in r.xsd_errors[:max_xsd]:
                    loc = f"строка {err.line}: " if err.line else ""
                    lines.append(f"    - {loc}{err.message}")
                if len(r.xsd_errors) > max_xsd:
                    lines.append(
                        f"    ... и ещё {len(r.xsd_errors) - max_xsd}")
            elif r.skipped and "xsd" in r.skipped:
                lines.append("  XSD: пропущено (--no-xsd)")
            else:
                lines.append("  XSD: OK")
        if r.sch_failures is not None and r.sch_stats:
            st = r.sch_stats
            non_mandatory = r.non_mandatory_failures
            missed = r.registration_missed_failures
            flagged = r.flagged_failures
            if flagged_only:
                if flagged:
                    lines.append(
                        f"  Schematron: вне обязательности или пропущено "
                        f"при регистрации — {len(flagged)}")
                    for f in flagged[:max_failures]:
                        rid = f" [{f.rule_id}]" if f.rule_id else ""
                        loc = f"строка {f.line}" if f.line else ""
                        lines.append(f"    - #{f.assert_index}{rid} "
                                     f"({loc}): {f.message}")
                else:
                    lines.append(
                        "  Schematron: нарушений вне обязательности нет")
            elif r.sch_failures:
                parts = []
                if missed:
                    parts.append(
                        f"пропущено при регистрации — {len(missed)}")
                suffix = ", " + ", ".join(parts) if parts else ""
                lines.append(
                    f"  Schematron: нарушений — {len(r.sch_failures)} "
                    f"из {st['checks']} проверок "
                    f"(критичных — {len(r.critical_failures)}, "
                    f"замечаний — {len(r.warning_failures)}){suffix}")
                for f in r.sch_failures[:max_failures]:
                    rid = f" [{f.rule_id}]" if f.rule_id else ""
                    loc = f"строка {f.line}" if f.line else ""
                    lines.append(f"    - #{f.assert_index}{rid}{_labels(f)} "
                                 f"({loc}): {f.message}")
                if len(r.sch_failures) > max_failures:
                    lines.append(
                        f"    ... и ещё {len(r.sch_failures) - max_failures}")
            else:
                lines.append(
                    f"  Schematron: OK ({st['checks']} проверок, "
                    f"{st['rules']} правил)")
            if not flagged_only and r.sch_failures:
                if non_mandatory:
                    lines.append(
                        f"  Не обязательность (оценка по формулировке): "
                        f"{len(non_mandatory)} — {_refs(non_mandatory)}")
                if missed:
                    lines.append(
                        f"  Пропущено при регистрации (журнал): "
                        f"{len(missed)} — {_refs(missed)}")
        elif "schematron" in r.skipped:
            lines.append("  Schematron: пропущено (--no-schematron)")
        if r.coverage_errors:
            lines.append(
                f"  ВНИМАНИЕ: движок не вычислил {r.coverage_errors} "
                f"правил(а) — вердикт неполный (см. --stats)")
        if show_stats and r.sch_stats:
            lines.append(f"  Статистика: {r.sch_stats}")
    return "\n".join(lines)


def render_json(results) -> str:
    payload = []
    for r in results:
        payload.append({
            "path": r.path,
            "ok": r.ok,
            "status": r.status,
            "parse_error": r.parse_error,
            "doc_type": r.doc_type,
            "doc_type_source": r.doc_type_source,
            "xsd_errors": [{"line": e.line, "message": e.message}
                           for e in r.xsd_errors],
            "schematron": {
                "stats": r.sch_stats,
                "coverage": {
                    "ok": r.coverage_ok,
                    "parse_errors": r.sch_stats.get("parse_errors", 0),
                    "assert_errors": r.sch_stats.get("assert_errors", 0),
                },
                "failures": [{
                    "assert_index": f.assert_index,
                    "rule_id": f.rule_id,
                    "message": f.message,
                    "context": f.context,
                    "line": f.line,
                    "mandatory": f.mandatory,
                    "registration_missed": f.registration_missed,
                } for f in r.sch_failures],
            },
            "coverage_ok": r.coverage_ok,
            "critical_count": len(r.critical_failures),
            "warning_count": len(r.warning_failures),
            "non_mandatory_count": len(r.non_mandatory_failures),
            "registration_missed_count": len(r.registration_missed_failures),
            "skipped": r.skipped,
        })
    return json.dumps(payload, ensure_ascii=False, indent=2)


SARIF_VERSION = "2.1.0"
_SARIF_SCHEMA = ("https://json.schemastore.org/sarif-2.1.0.json")


def render_sarif(results) -> str:
    rules = {}
    runs_results = []
    for r in results:
        uri = _uri(r.path)
        if r.parse_error:
            rid = "SEMD-PARSE"
            rules.setdefault(rid, {
                "id": rid,
                "name": "XmlParseError",
                "shortDescription": {"text": "Ошибка разбора XML"},
            })
            runs_results.append({
                "ruleId": rid,
                "level": "error",
                "message": {"text": r.parse_error},
                "locations": [{
                    "physicalLocation": {
                        "artifactLocation": {"uri": uri},
                        "region": {"startLine": 1},
                    },
                }],
            })
            continue
        for err in r.xsd_errors:
            rid = f"SEMD-{r.doc_type}-XSD"
            rules.setdefault(rid, {
                "id": rid,
                "name": f"XsdValidationError{r.doc_type}",
                "shortDescription": {
                    "text": f"Нарушение XSD-схемы СЭМД {r.doc_type}"},
            })
            runs_results.append({
                "ruleId": rid,
                "level": "error",
                "message": {"text": err.message},
                "locations": [{
                    "physicalLocation": {
                        "artifactLocation": {"uri": uri},
                        "region": {"startLine": err.line or 1},
                    },
                }],
            })
        for f in r.sch_failures:
            rid = f"SEMD-{r.doc_type}-SCH-{f.assert_index:04d}"
            rules.setdefault(rid, {
                "id": rid,
                "name": f"Schematron{r.doc_type}Assert{f.assert_index}",
                "shortDescription": {"text": f.message[:400]},
                "fullDescription": {"text": f.message},
                "helpUri": REPO_URL,
                "properties": {
                    "tags": (["schematron"]
                             + ([] if f.mandatory else ["not-mandatory"])
                             + (["registration-missed"]
                                if f.registration_missed else [])),
                    "semdRuleId": f.rule_id,
                    "mandatory": f.mandatory,
                    "registrationMissed": f.registration_missed,
                    "problem.severity": ("error" if f.mandatory
                                         else "warning")},
            })
            runs_results.append({
                "ruleId": rid,
                "level": "error" if f.mandatory else "warning",
                "message": {"text": f.message},
                "properties": {"mandatory": f.mandatory,
                               "registrationMissed": f.registration_missed},
                "locations": [{
                    "physicalLocation": {
                        "artifactLocation": {"uri": uri},
                        "region": {"startLine": f.line or 1},
                    },
                }],
            })
        if r.coverage_errors:
            rid = "SEMD-COVERAGE"
            rules.setdefault(rid, {
                "id": rid,
                "name": "CoverageIncomplete",
                "shortDescription": {
                    "text": "Движок не вычислил часть правил"},
                "helpUri": REPO_URL,
                "properties": {"tags": ["schematron"],
                               "problem.severity": "warning"},
            })
            runs_results.append({
                "ruleId": rid,
                "level": "warning",
                "message": {"text": (
                    f"Движок не вычислил {r.coverage_errors} проверок — "
                    "вердикт неполный")},
                "locations": [{
                    "physicalLocation": {
                        "artifactLocation": {"uri": uri},
                        "region": {"startLine": 1},
                    },
                }],
            })
    sarif = {
        "$schema": _SARIF_SCHEMA,
        "version": SARIF_VERSION,
        "runs": [{
            "tool": {
                "driver": {
                    "name": "semd-validator",
                    "version": __version__,
                    "informationUri": REPO_URL,
                    "helpUri": REPO_URL + "#readme",
                    "rules": list(rules.values()),
                },
            },
            "results": runs_results,
        }],
    }
    return json.dumps(sarif, ensure_ascii=False, indent=2)
