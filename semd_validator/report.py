"""Форматы отчётов: text, json, sarif (GitHub code scanning)."""

from __future__ import annotations

import json

from . import __version__


def render_text(results, show_stats: bool = False, max_failures: int = 50) -> str:
    lines = []
    for r in results:
        lines.append(f"== {r.path}")
        if r.parse_error:
            lines.append(f"  ОШИБКА: {r.parse_error}")
            continue
        type_name = f"СЭМД {r.doc_type}"
        if r.doc_type_source:
            type_name += f" (определено по {r.doc_type_source})"
        lines.append(f"  {type_name}")
        if r.xsd_errors:
            lines.append(f"  XSD: нарушений — {len(r.xsd_errors)}")
            for err in r.xsd_errors[:max_failures]:
                loc = f"строка {err.line}: " if err.line else ""
                lines.append(f"    - {loc}{err.message}")
            if len(r.xsd_errors) > max_failures:
                lines.append(f"    ... и ещё {len(r.xsd_errors) - max_failures}")
        elif r.skipped and "xsd" in r.skipped:
            lines.append("  XSD: пропущено (--no-xsd)")
        else:
            lines.append("  XSD: OK")
        if r.sch_failures is not None and r.sch_stats:
            st = r.sch_stats
            if r.sch_failures:
                lines.append(
                    f"  Schematron: нарушений — {len(r.sch_failures)} "
                    f"из {st['checks']} проверок")
                for f in r.sch_failures[:max_failures]:
                    rid = f" [{f.rule_id}]" if f.rule_id else ""
                    loc = f"строка {f.line}" if f.line else ""
                    lines.append(f"    - #{f.assert_index}{rid} ({loc}): "
                                 f"{f.message}")
                if len(r.sch_failures) > max_failures:
                    lines.append(
                        f"    ... и ещё {len(r.sch_failures) - max_failures}")
            else:
                lines.append(
                    f"  Schematron: OK ({st['checks']} проверок, "
                    f"{st['rules']} правил)")
        elif "schematron" in r.skipped:
            lines.append("  Schematron: пропущено (--no-schematron)")
        if show_stats and r.sch_stats:
            lines.append(f"  Статистика: {r.sch_stats}")
    return "\n".join(lines)


def render_json(results) -> str:
    payload = []
    for r in results:
        payload.append({
            "path": r.path,
            "ok": r.ok,
            "parse_error": r.parse_error,
            "doc_type": r.doc_type,
            "doc_type_source": r.doc_type_source,
            "xsd_errors": [{"line": e.line, "message": e.message}
                           for e in r.xsd_errors],
            "schematron": {
                "stats": r.sch_stats,
                "failures": [{
                    "assert_index": f.assert_index,
                    "rule_id": f.rule_id,
                    "message": f.message,
                    "context": f.context,
                    "line": f.line,
                } for f in r.sch_failures],
            },
            "skipped": r.skipped,
        })
    return json.dumps(payload, ensure_ascii=False, indent=2)


SARIF_VERSION = "2.1.0"
_SARIF_SCHEMA = ("https://json.schemastore.org/sarif-2.1.0.json")


def render_sarif(results) -> str:
    rules = {}
    runs_results = []
    for r in results:
        uri = r.path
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
            rid = "SEMD-XSD"
            rules.setdefault(rid, {
                "id": rid,
                "name": "XsdValidationError",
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
            rid = f"SEMD-SCH-{f.assert_index:04d}"
            rules.setdefault(rid, {
                "id": rid,
                "name": f"SchematronAssert{f.assert_index}",
                "shortDescription": {"text": f.message[:400]},
                "fullDescription": {"text": f.message},
                "properties": {"tags": ["schematron"],
                               "problem.severity": "error"},
            })
            runs_results.append({
                "ruleId": rid,
                "level": "error",
                "message": {"text": f.message},
                "locations": [{
                    "physicalLocation": {
                        "artifactLocation": {"uri": uri},
                        "region": {"startLine": f.line or 1},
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
                    "informationUri": "https://github.com/",
                    "rules": list(rules.values()),
                },
            },
            "results": runs_results,
        }],
    }
    return json.dumps(sarif, ensure_ascii=False, indent=2)
