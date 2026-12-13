#!/usr/bin/env python3
"""Подготовка данных валидатора из корпуса НПА_и_методички_СЭМД.

Копирует XSD/schematron/примеры в semd_validator/data и вносит одну
техническую правку: пути schemaLocation с обратными слэшами
(Windows-стиль) заменяются на прямые — иначе libxml2 не находит
включаемые схемы. Содержание схем и правил не меняется.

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


def main() -> int:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else CORPUS_DEFAULT
    if not corpus.is_dir():
        print(f"корпус не найден: {corpus}", file=sys.stderr)
        return 2
    repo = Path(__file__).resolve().parent.parent
    data = repo / "semd_validator" / "data"
    if data.exists():
        shutil.rmtree(data)

    stats = {"schemaLocation": 0}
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
            if n1:
                xsd.write_text(text, encoding="utf-8")
            stats["schemaLocation"] += n1

        sch = next((src / "schematron").glob("*.sch"))
        shutil.copy(sch, dst / "schematron" / f"{code}.sch")
        for xml in (src / "xml").glob("*.xml"):
            shutil.copy(xml, dst / "examples" / xml.name)

    print(f"schemaLocation fixes: {stats['schemaLocation']}")
    print("data prepared at", data)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
