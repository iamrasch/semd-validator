"""Семантика XPath-движка и политика вердикта (покрытие, РЭМД-пробелы)."""

from __future__ import annotations

from pathlib import Path

import pytest
from lxml import etree

from semd_validator import cli, report
from semd_validator import validate as validate_mod
from semd_validator import xpath_engine as E
from semd_validator.schematron import Failure, Schematron, run
from semd_validator.validate import FileResult, validate_file

DATA = Path(__file__).resolve().parent.parent / "semd_validator" / "data"
EXAMPLES_262 = sorted((DATA / "262" / "examples").glob("*.xml"))
NS = "{urn:hl7-org:v3}"


def _eval(expr, nodes):
    return E.evaluate(E.parse(expr, {}), nodes)


# ---------------------------------------------------------------------------
# XPath: пустые последовательности
# ---------------------------------------------------------------------------

def test_missing_attribute_not_equal_is_false():
    root = etree.fromstring(f'<id xmlns="{E.CDA_NS}" root="1.2.3"/>')
    assert E.truthy(_eval("@nullFlavor != 'NI'", [root])) is False
    assert E.truthy(_eval("@nullFlavor = 'NI'", [root])) is False
    assert E.truthy(_eval("@root != ''", [root])) is True


def test_empty_comparison_matches_xpath():
    root = etree.fromstring(f'<x xmlns="{E.CDA_NS}"/>')
    # lxml (XPath 1.0) — эталон
    assert root.xpath("@a != 'v'") is False
    assert root.xpath("@a = 'v'") is False


# ---------------------------------------------------------------------------
# XPath: matches, substring, абсолютные пути, позиции
# ---------------------------------------------------------------------------

def test_matches_is_substring_search():
    assert E.truthy(_eval("matches('abc', 'b')", [])) is True
    assert E.truthy(_eval("matches('abc', '^b')", [])) is False
    assert E.truthy(_eval("matches('abc', '^a.c$')", [])) is True


@pytest.mark.parametrize("expr,expected", [
    ("substring('12345', 1, 3)", "123"),
    ("substring('12345', 2)", "2345"),
    ("substring('12345', 0)", "12345"),
    ("substring('12345', -1)", "12345"),
    ("substring('12345', 0, 1)", ""),
    ("substring('12345', 1.5, 2.6)", "234"),
])
def test_substring_matches_xpath(expr, expected):
    assert E.node_string_value(_eval(expr, [])[0]) == expected


def test_absolute_path_uses_document_root():
    root = etree.fromstring(
        f'<ClinicalDocument xmlns="{E.CDA_NS}"><a><b/></a><c/></ClinicalDocument>')
    a = root.find(f"{NS}a")
    assert len(E.evaluate_path(E.parse("//c", {}), [a])) == 1
    assert len(E.evaluate_path(E.parse("/ClinicalDocument", {}), [a])) == 1


def test_descendant_axis_does_not_duplicate_root():
    root = etree.fromstring(f'<ClinicalDocument xmlns="{E.CDA_NS}"><c/></ClinicalDocument>')
    dr = E.DocRoot(root)
    assert len(E.evaluate_path(E.parse("//ClinicalDocument", {}), [dr])) == 1
    assert len(E.evaluate_path(E.parse("//c", {}), [dr])) == 1


def test_position_and_last_inside_predicate():
    root = etree.fromstring(f'<a xmlns="{E.CDA_NS}"><b n="1"/><b n="2"/><b n="3"/></a>')
    nodes = E.evaluate_path(E.parse("b[position()=last()]", {}), [root])
    assert len(nodes) == 1
    assert nodes[0].get("n") == "3"


# ---------------------------------------------------------------------------
# Ложные пропуски: отсутствующий необязательный атрибут
# ---------------------------------------------------------------------------

@pytest.mark.parametrize("attr,rule_id", [
    ("mediaType", "У3-11.1.2.1.1"),
    ("assigningAuthorityName", "У1-12.1.8.2"),
])
def test_missing_optional_attribute_is_reported(tmp_path, attr, rule_id):
    tree = etree.parse(str(EXAMPLES_262[0]))
    for el in tree.getroot().iter():
        el.attrib.pop(attr, None)
    path = tmp_path / f"no_{attr}.xml"
    tree.write(path, encoding="UTF-8", xml_declaration=True)

    r = validate_file(path)
    assert not r.xsd_errors, "XSD не требует этот атрибут — проверяет schematron"
    assert rule_id in {f.rule_id for f in r.sch_failures}


# ---------------------------------------------------------------------------
# Покрытие движка — в вердикте
# ---------------------------------------------------------------------------

def test_unsupported_expression_is_counted(tmp_path):
    sch_path = tmp_path / "x.sch"
    sch_path.write_text(
        '<schema xmlns="http://purl.oclc.org/dsdl/schematron"><pattern>'
        '<rule context="root"><assert test="contains(., \'x\')">bad</assert>'
        '</rule></pattern></schema>', encoding="utf-8")
    doc = etree.fromstring(f'<root xmlns="{E.CDA_NS}">x</root>')
    failures, stats = run(doc, Schematron.load(sch_path))
    assert not failures
    assert stats["assert_errors"] == 1


def test_cli_returns_3_when_coverage_incomplete(monkeypatch, capsys):
    monkeypatch.setattr(cli, "validate_file",
                        lambda *a, **kw: FileResult(path="x", coverage_errors=2))
    assert cli.main(["x.xml"]) == 3
    assert "вердикт неполный" in capsys.readouterr().out


def test_coverage_ok_false_in_json():
    r = FileResult(path="x", doc_type="262",
                   sch_stats={"parse_errors": 1, "assert_errors": 0})
    r.coverage_errors = 1
    payload = report.render_json([r])
    assert '"coverage_ok": false' in payload


# ---------------------------------------------------------------------------
# Пробелы регистрации в РЭМД
# ---------------------------------------------------------------------------

def test_remd_gap_marked_and_grouped(monkeypatch, capsys):
    monkeypatch.setattr(validate_mod, "remd_gaps", lambda: (("У1-1", ""),))
    r = validate_file(DATA.parents[1] / "demo" / "10_invalid_missing_realm_code.xml")
    gaps = r.remd_gap_failures
    assert gaps and all(f.rule_id == "У1-1" for f in gaps)

    text = report.render_text([r])
    assert "не ловит РЭМД" in text
    assert "Вне проверок регистрации в РЭМД" in text
    payload = report.render_json([r])
    assert '"remd_gap": true' in payload


def test_remd_gaps_only_filters_text(monkeypatch):
    monkeypatch.setattr(validate_mod, "remd_gaps", lambda: (("У1-1", ""),))
    r = validate_file(DATA.parents[1] / "demo" / "10_invalid_missing_realm_code.xml")
    text = report.render_text([r], gaps_only=True)
    assert "У1-1" in text


def test_seed_gap_rule_is_real(tmp_path):
    # Журнал наблюдений: У3-21 (section без entry) регистрация пропускает.
    tree = etree.parse(str(EXAMPLES_262[0]))
    for section in tree.getroot().iter(f"{NS}section"):
        code = section.find(f"{NS}code")
        if code is not None and code.get("code") == "VITALPARAM":
            for entry in list(section.findall(f"{NS}entry")):
                section.remove(entry)
    path = tmp_path / "no_entry.xml"
    tree.write(path, encoding="UTF-8", xml_declaration=True)

    r = validate_file(path)
    assert not r.xsd_errors, "XSD это не проверяет — только schematron"
    gaps = [f for f in r.sch_failures if f.rule_id == "У3-21"]
    assert gaps and all(f.remd_gap for f in gaps)


# ---------------------------------------------------------------------------
# --max-failures не усекает машинные отчёты
# ---------------------------------------------------------------------------

def test_max_failures_not_forwarded_to_validator(monkeypatch, capsys):
    seen = {}

    def fake(path, **kwargs):
        seen.update(kwargs)
        return FileResult(path=str(path))

    monkeypatch.setattr(cli, "validate_file", fake)
    cli.main(["x.xml", "--max-failures", "1"])
    assert "max_schematron_failures" not in seen


def test_max_failures_truncates_text_only():
    r = FileResult(path="x", doc_type="262",
                   sch_stats={"checks": 5, "rules": 1})
    r.sch_failures = [Failure(i, "R", "m", "ctx", 1) for i in range(1, 4)]
    assert "и ещё 2" in report.render_text([r], max_failures=1)
    assert report.render_json([r]).count('"assert_index"') == 3
