#!/usr/bin/env python3
"""Подготовка данных валидатора из корпуса НПА_и_методички_СЭМД.

Копирует XSD/schematron/примеры в semd_validator/data и вносит две
нейтрализующие правки для совместимости с libxml2 (lxml):

1. Пути schemaLocation с обратными слэшами (Windows-стиль) -> прямые.
   Правка точечная, только внутри атрибутов schemaLocation.
2. Ограничения на базе типа cs с facet enumeration: у базового типа cs
   паттерн ``[^/s]+``, и libxml2 отклоняет значения enumeration, его
   нарушающие (например 'application/dicom'). Патчатся только такие
   ограничения (базовая замена на xsd:token); именованные типы без
   нарушений не трогаем, иначе ломается проверка вывода атрибутов. Ограничения на базе uid не трогаем: с
   корректным паттерном oid значения проходят, а смена базового типа
   ломает проверку вывода атрибутов.

Запуск:  python3 scripts/prepare_data.py <путь_к_корпусу_НПА_и_методички_СЭМД>
"""

from __future__ import annotations

import re
import shutil
import sys
from pathlib import Path

CORPUS_DEFAULT = Path("/Users/rasch/rag/corpus/Работа/НПА_и_методички_СЭМД")
SRC_DIRS = {
    "262": "262_Протокол_ДН_1.2.643.5.1.13.13.15.123.1",
    "282": "282_Направление_на_ДМ_1.2.643.5.1.13.13.15.134.1",
}
XSD_SUBDIRS = {
    "262": "XSD_CDA_ПРОТОКОЛ_ПО_РЕЗУЛЬТАТАМ_ДН_ЗА_СОСТОЯНИЕМ_ЗДОРОВЬЯ_ПАЦИЕНТА_Р1",
    "282": "XSD_НАПРАВЛЕНИЕ_НА_ДИСТАНЦИОННОЕ_НАБЛЮДЕНИЕ_Р1",
}
UNION_BASES = ("cs", "hl7:cs")
# самый внутренний restriction (без вложенных restriction)
_RESTRICTION_RE = re.compile(
    r'<xsd:restriction base="([^"]+)">((?:(?!<xsd:restriction).)*?)</xsd:restriction>',
    re.S)
_SCHEMA_LOCATION_RE = re.compile(r'(schemaLocation=")([^"]*)(")')


def fix_schema_locations(text: str) -> tuple[str, int]:
    count = 0

    def repl(m):
        nonlocal count
        if "\\" in m.group(2):
            count += 1
            return m.group(1) + m.group(2).replace("\\", "/") + m.group(3)
        return m.group(0)

    return _SCHEMA_LOCATION_RE.sub(repl, text), count


CS_PATTERN = re.compile(r"[^/s]+")


def _cs_violations(m):
    """Есть ли в enumeration значения, нарушающие паттерн cs."""
    for em in re.finditer(r'<xsd:enumeration value="([^"]*)"', m.group(2)):
        if not CS_PATTERN.fullmatch(em.group(1)):
            return True
    return False


def fix_union_restrictions(text: str) -> tuple[str, int]:
    count = 0

    def repl(m):
        nonlocal count
        base = m.group(1)
        if base in UNION_BASES and "<xsd:enumeration" in m.group(2) \
                and _cs_violations(m):
            count += 1
            new_base = "xsd:token"
            return m.group(0).replace(f'base="{base}"', f'base="{new_base}"', 1)
        return m.group(0)

    prev = None
    while prev != text:
        prev = text
        text = _RESTRICTION_RE.sub(repl, text)
    return text, count


def main() -> int:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else CORPUS_DEFAULT
    if not corpus.is_dir():
        print(f"корпус не найден: {corpus}", file=sys.stderr)
        return 2
    repo = Path(__file__).resolve().parent.parent
    data = repo / "semd_validator" / "data"
    if data.exists():
        shutil.rmtree(data)

    stats = {"schemaLocation": 0, "union": 0}
    for code, dirname in SRC_DIRS.items():
        src = corpus / dirname
        dst = data / code
        (dst / "schematron").mkdir(parents=True)
        (dst / "examples").mkdir(parents=True)

        xsd_src = src / "xsd" / XSD_SUBDIRS[code]
        shutil.copytree(xsd_src, dst / "xsd")
        for xsd in (dst / "xsd").rglob("*.xsd"):
            text = xsd.read_text(encoding="utf-8")
            text, n1 = fix_schema_locations(text)
            text, n2 = fix_union_restrictions(text)
            if n1 or n2:
                xsd.write_text(text, encoding="utf-8")
            stats["schemaLocation"] += n1
            stats["union"] += n2

        sch = next((src / "schematron").glob("*.sch"))
        shutil.copy(sch, dst / "schematron" / f"{code}.sch")
        for xml in (src / "xml").glob("*.xml"):
            shutil.copy(xml, dst / "examples" / xml.name)

    print(f"schemaLocation fixes: {stats['schemaLocation']}, "
          f"union restriction fixes: {stats['union']}")
    print("data prepared at", data)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
