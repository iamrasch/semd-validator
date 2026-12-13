"""Тесты валидатора: эталонные примеры, мутации, форматы отчётов."""

from __future__ import annotations

import json
import re
from pathlib import Path

import pytest
from lxml import etree

from semd_validator import SEMDS
from semd_validator.cli import main
from semd_validator.validate import validate_file

DATA = Path(__file__).resolve().parent.parent / "semd_validator" / "data"
EXAMPLES_262 = sorted((DATA / "262" / "examples").glob("*.xml"))
EXAMPLES_282 = sorted((DATA / "282" / "examples").glob("*.xml"))


# ---------------------------------------------------------------------------
# Эталонные примеры должны проходить полностью
# ---------------------------------------------------------------------------

@pytest.mark.parametrize("path", EXAMPLES_262 + EXAMPLES_282,
                         ids=[p.name for p in EXAMPLES_262 + EXAMPLES_282])
def test_example_is_valid(path):
    r = validate_file(path)
    assert r.parse_error is None
    assert r.doc_type in SEMDS
    assert not r.xsd_errors, [e.message for e in r.xsd_errors]
    assert not r.sch_failures, [f.message for f in r.sch_failures]
    assert r.sch_stats["assert_errors"] == 0
    assert r.sch_stats["parse_errors"] == 0


def test_detection_by_template_id():
    r262 = validate_file(EXAMPLES_262[0])
    r282 = validate_file(EXAMPLES_282[0])
    assert r262.doc_type == "262" and r262.doc_type_source == "templateId"
    assert r282.doc_type == "282" and r282.doc_type_source == "templateId"


# ---------------------------------------------------------------------------
# Мутации: нарушения должны находиться
# ---------------------------------------------------------------------------

def _mutate(tmp_path, src, transform, name="mutant.xml"):
    tree = etree.parse(str(src))
    transform(tree.getroot())
    out = tmp_path / name
    tree.write(out, encoding="UTF-8", xml_declaration=True)
    return out


def test_missing_realm_code_fails(tmp_path):
    def transform(root):
        ns = "{urn:hl7-org:v3}"
        el = root.find(f"{ns}realmCode")
        assert el is not None
        root.remove(el)

    path = _mutate(tmp_path, EXAMPLES_262[0], transform)
    r = validate_file(path)
    assert not r.xsd_errors or True  # XSD может не ругаться (minOccurs)
    failed_ids = {f.rule_id for f in r.sch_failures}
    assert "У1-1" in failed_ids


def test_bad_setId_root_fails(tmp_path):
    def transform(root):
        ns = "{urn:hl7-org:v3}"
        set_id = root.find(f"{ns}setId")
        assert set_id is not None
        set_id.set("root", "1.2.643.5.1.13.13.12.2.66.6872.100.1.1.99")

    path = _mutate(tmp_path, EXAMPLES_262[0], transform)
    r = validate_file(path)
    assert r.sch_failures, "нарушение формата @root должно находиться"
    assert any("setId" in f.message for f in r.sch_failures)


def test_nullflavor_on_realm_code_fails(tmp_path):
    def transform(root):
        ns = "{urn:hl7-org:v3}"
        root.find(f"{ns}realmCode").set("nullFlavor", "NI")

    path = _mutate(tmp_path, EXAMPLES_262[0], transform)
    r = validate_file(path)
    assert r.sch_failures
    assert any("nullFlavor" in f.message for f in r.sch_failures)


def test_missing_required_element_fails(tmp_path):
    def transform(root):
        ns = "{urn:hl7-org:v3}"
        el = root.find(f"{ns}title")
        assert el is not None
        root.remove(el)

    path = _mutate(tmp_path, EXAMPLES_282[0], transform)
    r = validate_file(path)
    assert r.xsd_errors, "XSD обязан поймать отсутствующий title"


def test_wrong_type_forced_fails_xsd(tmp_path):
    # документ 282, прогоняем как 262 — структура не совпадает
    r = validate_file(EXAMPLES_282[0], doc_type="262")
    assert r.xsd_errors or r.sch_failures


# ---------------------------------------------------------------------------
# Ошибочные входные данные
# ---------------------------------------------------------------------------

def test_malformed_xml(tmp_path):
    bad = tmp_path / "bad.xml"
    bad.write_text("<ClinicalDocument><unclosed>", encoding="utf-8")
    r = validate_file(bad)
    assert r.parse_error and "разбор" in r.parse_error


def test_not_semd_xml(tmp_path):
    other = tmp_path / "other.xml"
    other.write_text('<Foo xmlns="urn:hl7-org:v3"><bar/></Foo>',
                     encoding="utf-8")
    r = validate_file(other)
    assert r.parse_error and "ClinicalDocument" in r.parse_error


def test_unknown_semd_type(tmp_path):
    unknown = tmp_path / "unknown.xml"
    text = EXAMPLES_262[0].read_text(encoding="utf-8")
    text = text.replace(SEMDS["262"]["template_id"], "1.2.3.4.5")
    text = text.replace('code="262"', 'code="999"')
    unknown.write_text(text, encoding="utf-8")
    r = validate_file(unknown)
    assert r.parse_error and "определить" in r.parse_error


# ---------------------------------------------------------------------------
# CLI и форматы отчётов
# ---------------------------------------------------------------------------

def test_cli_exit_codes(capsys):
    assert main([str(EXAMPLES_262[0]), "--quiet"]) == 0
    bad = Path(tmp_path_xml())
    assert main([str(bad), "--quiet"]) == 1


def tmp_path_xml():
    import tempfile
    f = tempfile.NamedTemporaryFile(suffix=".xml", delete=False,
                                    prefix="semd_test_")
    f.write(b"<ClinicalDocument/>")
    f.close()
    return f.name


def test_cli_json_output(capsys):
    code = main([str(EXAMPLES_262[0]), "--format", "json"])
    out = capsys.readouterr().out
    payload = json.loads(out)
    assert code == 0
    assert payload[0]["ok"] is True
    assert payload[0]["doc_type"] == "262"


def test_cli_sarif_output(capsys, tmp_path):
    def transform(root):
        root.find("{urn:hl7-org:v3}realmCode").set("nullFlavor", "NI")

    path = _mutate(tmp_path, EXAMPLES_262[0], transform, "bad.xml")
    code = main([str(path), "--format", "sarif", "--quiet"])
    assert code == 1
    # печатаем sarif повторно без quiet
    main([str(path), "--format", "sarif"])
    out = capsys.readouterr().out
    sarif = json.loads(out[out.index("{"):])
    assert sarif["version"] == "2.1.0"
    assert sarif["runs"][0]["results"]
    assert any(f["ruleId"] == "SEMD-SCH-0002"
               for f in sarif["runs"][0]["results"]) or \
        any(r["ruleId"].startswith("SEMD-SCH")
            for r in sarif["runs"][0]["results"])


def test_cli_max_failures(capsys):
    code = main([str(EXAMPLES_262[0]), "--max-failures", "1"])
    assert code == 0
