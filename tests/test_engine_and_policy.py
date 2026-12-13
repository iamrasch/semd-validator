"""Семантика XPath-движка и политика вердикта (покрытие, обязательность)."""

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
# Обязательность и журнал регистрации
# ---------------------------------------------------------------------------

def test_registration_missed_marked(monkeypatch):
    monkeypatch.setattr(validate_mod, "registration_observations",
                        lambda: (("У1-1", ""),))
    r = validate_file(DATA.parents[1] / "demo" / "10_invalid_missing_realm_code.xml")
    missed = r.registration_missed_failures
    assert missed and all(f.rule_id == "У1-1" for f in missed)

    text = report.render_text([r])
    assert "пропущено при регистрации" in text
    payload = report.render_json([r])
    assert '"registration_missed": true' in payload


def test_not_mandatory_filters_text(monkeypatch):
    monkeypatch.setattr(validate_mod, "registration_observations",
                        lambda: (("У1-1", ""),))
    r = validate_file(DATA.parents[1] / "demo" / "10_invalid_missing_realm_code.xml")
    text = report.render_text([r], flagged_only=True)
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
    assert gaps and all(f.registration_missed for f in gaps)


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


# ---------------------------------------------------------------------------
# Позиционные предикаты, union, оси — регрессии из второго ревью
# ---------------------------------------------------------------------------

def _tree(xml: str):
    return etree.fromstring(f'<r xmlns="{E.CDA_NS}">{xml}</r>')


def _nodes(expr, root):
    return E.evaluate_path(E.parse(expr, {}), [root])


def test_positional_predicates_are_per_parent():
    root = _tree('<a><b n="1"/><b n="2"/></a>'
                 '<a><b n="3"/><b n="4"/></a>')
    assert len(_nodes("a/b[1]", root)) == 2
    assert len(_nodes("a/b[last()]", root)) == 2
    assert len(_nodes("a/b[position()=2]", root)) == 2
    assert len(_nodes("//b[1]", root)) == 2


def test_numeric_predicates_compare_to_position():
    root = _tree('<a><b n="1"/><b n="2"/></a>'
                 '<a><b n="3"/><b n="4"/></a>')
    assert len(_nodes("a/b[last()-1]", root)) == 2
    assert len(_nodes("a/b[2.5]", root)) == 0
    assert len(_nodes("a/b[0]", root)) == 0


def test_descendant_axis_excludes_self():
    root = _tree('<a><a/></a>')
    assert len(_nodes("a//a", root)) == 1
    assert len(_nodes("//a", root)) == 2


def test_union_and_parent_are_deduplicated():
    root = _tree('<a><b/></a><a><b/></a>')
    assert len(_nodes("a|a", root)) == 2
    assert len(_nodes("a/b|a/b", root)) == 2
    assert len(_nodes("a/b/..", root)) == 2


def test_wildcards_ignore_comments_and_pis():
    root = _tree('<!--c--><a x="1"/><b/><?pi x?>')
    # //* — абсолютный путь от корня документа: r, a, b (без комментариев)
    assert len(_nodes("//*", root)) == 3
    assert len(_nodes("*", root)) == 2
    a = root.find(f"{NS}a")
    assert E.node_string_value(_eval("count(@*)", [a])[0]) == "1"


def test_single_comparison_operators():
    root = _tree('<b n="5"/>')
    assert len(_nodes("b[@n < 6]", root)) == 1
    assert len(_nodes("b[@n > 6]", root)) == 0
    assert E.truthy(_eval("2 < 3", [])) is True


def test_matches_flags_and_invalid_regex():
    assert E.truthy(_eval("matches('ABC', 'b', 'i')", [])) is True
    with pytest.raises(RuntimeError):
        _eval("matches('x', '[')", [])
    root = _tree('<b p="b"/>')
    assert E.truthy(_eval("matches('abc', @p)", [root.find(f"{NS}b")])) is True


def test_division_by_zero_is_infinity():
    assert _eval("1 div 0", [])[0][1] == float("inf")
    assert _eval("0 div 0", [])[0][1] != _eval("0 div 0", [])[0][1]


def test_observations_reload_on_mtime(tmp_path, monkeypatch):
    path = tmp_path / "observations.json"
    path.write_text('{"observations": []}', encoding="utf-8")
    monkeypatch.setattr(validate_mod, "_OBSERVATIONS", path)
    assert validate_mod.registration_observations() == ()
    path.write_text('{"observations": [{"rule_id": "У1-1"}]}',
                    encoding="utf-8")
    import os
    os.utime(path, (path.stat().st_atime + 5, path.stat().st_mtime + 5))
    assert validate_mod.registration_observations() == (("У1-1", ""),)


def test_not_mandatory_exit_code(capsys):
    demo = DATA.parents[1] / "demo" / "10_invalid_missing_realm_code.xml"
    assert cli.main([str(demo), "--not-mandatory", "--quiet"]) == 0


def test_max_failures_zero_is_rejected(capsys):
    with pytest.raises(SystemExit) as exc:
        cli.main(["x.xml", "--max-failures", "0"])
    assert exc.value.code == 2


def test_detect_type_ignores_nested_code(tmp_path):
    doc = (f'<ClinicalDocument xmlns="{E.CDA_NS}">'
           '<component><code code="262"/></component></ClinicalDocument>')
    path = tmp_path / "nested.xml"
    path.write_text(doc, encoding="utf-8")
    r = validate_file(path, use_xsd=False, use_schematron=False)
    assert r.parse_error and "определить" in r.parse_error


def test_sarif_coverage_notification_and_type_ids():
    r262 = FileResult(path="a.xml", doc_type="262", coverage_errors=1)
    r262.sch_stats = {"parse_errors": 1, "assert_errors": 0}
    r262.sch_failures = [Failure(2, "У1-1", "m", "ctx", 1)]
    r282 = FileResult(path="b.xml", doc_type="282")
    r282.sch_failures = [Failure(2, "У1-1", "m", "ctx", 1)]
    import json
    sarif = json.loads(report.render_sarif([r262, r282]))
    run = sarif["runs"][0]
    ids = [rule["id"] for rule in run["tool"]["driver"]["rules"]]
    assert "SEMD-262-SCH-0002" in ids and "SEMD-282-SCH-0002" in ids
    assert any(res["ruleId"] == "SEMD-COVERAGE" for res in run["results"])
    assert any(res["level"] == "warning" for res in run["results"])


def test_mandatory_classifier():
    assert validate_mod._is_mandatory(
        "У1-1: Элемент ClinicalDocument ОБЯЗАН содержать один [1..1] элемент realmCode")
    assert validate_mod._is_mandatory(
        "У1-7: Элемент ClinicalDocument ДОЛЖЕН содержать один [1..1] элемент effectiveTime")
    assert not validate_mod._is_mandatory(
        "У1-1: Элемент realmCode не должен иметь атрибут @nullFlavor")
    assert not validate_mod._is_mandatory(
        "У1-16: Элемент ClinicalDocument МОЖЕТ содержать произвольное количество [0..*] элементов")


def test_non_mandatory_failure_is_flagged():
    # запрет @nullFlavor — не обязательность
    demo = DATA.parents[1] / "demo" / "12_invalid_realm_code_nullflavor.xml"
    r = validate_file(demo)
    flagged = [f for f in r.sch_failures if not f.mandatory]
    assert flagged and not any(f.registration_missed for f in flagged)


def test_mandatory_failure_is_not_gap_without_observation():
    demo = DATA.parents[1] / "demo" / "10_invalid_missing_realm_code.xml"
    r = validate_file(demo)
    assert r.sch_failures
    assert all(f.mandatory and not f.registration_missed
               for f in r.sch_failures)


# ---------------------------------------------------------------------------
# Статусы: замечания не делают документ невалидным
# ---------------------------------------------------------------------------

def _result_with(**failure_kwargs):
    r = FileResult(path="x.xml", doc_type="262")
    r.sch_stats = {"checks": 1, "rules": 1}
    if failure_kwargs:
        r.sch_failures = [Failure(1, "Р", "m", "ctx", 1, **failure_kwargs)]
    return r


def test_statuses():
    assert _result_with().status == "valid"
    assert _result_with(mandatory=False).status == "valid_with_warnings"
    assert _result_with(mandatory=True).status == "invalid"
    assert _result_with().ok is True
    assert _result_with(mandatory=False).ok is True
    assert _result_with(mandatory=True).ok is False


def test_cli_exit_codes_for_warnings(monkeypatch, capsys):
    result = _result_with(mandatory=False)
    monkeypatch.setattr(cli, "validate_file", lambda *a, **kw: result)
    assert cli.main(["x.xml", "--quiet"]) == 0
    assert cli.main(["x.xml", "--quiet", "--strict"]) == 4


def test_json_status_and_counts():
    payload = report.render_json([_result_with(mandatory=False)])
    assert '"status": "valid_with_warnings"' in payload
    assert '"warning_count": 1' in payload
    assert '"critical_count": 0' in payload


def test_sarif_non_mandatory_is_warning():
    import json
    sarif = json.loads(report.render_sarif([_result_with(mandatory=False)]))
    res = sarif["runs"][0]["results"][0]
    assert res["level"] == "warning"
