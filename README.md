# semd-validator

![CI](https://github.com/iamrasch/semd-validator/actions/workflows/ci.yml/badge.svg)

Валидатор структурированных электронных медицинских документов (СЭМД)
дистанционного наблюдения для ЕГИСЗ:

- **СЭМД 262** — «Протокол по результатам дистанционного наблюдения за
  состоянием здоровья пациента» (OID руководства
  `1.2.643.5.1.13.13.15.123.1`);
- **СЭМД 282** — «Направление на дистанционное наблюдение за состоянием
  здоровья пациента» (OID руководства
  `1.2.643.5.1.13.13.15.134.1`).

Проверки:

1. **Определение вида СЭМД** по `templateId` (основной признак) или коду
   документа; можно задать явно через `--type`.
2. **XSD-валидация** — профильные CDA-схемы из официальных комплектов.
3. **Schematron** — все бизнес-правила руководства по реализации
   (262: 2550 assert-правил, 282: 1080). Движок — собственный
   интерпретатор подмножества XPath 1.0/2.0 на чистом Python поверх
   lxml: без Saxon/Java, работает в любом окружении с Python 3.10+.

## Установка

```bash
pip install .
# или из репозитория:
python -m venv .venv && .venv/bin/pip install .
```

Зависимость всего одна — `lxml`.

## Использование CLI

```bash
# один файл
semd-validate протокол.xml

# несколько файлов, отчёт в JSON
semd-validate *.xml --format json

# SARIF для GitHub code scanning
semd-validate *.xml --format sarif > results.sarif

# только XSD / только schematron, лимит показов
semd-validate *.xml --no-schematron --max-failures 10
```

Код возврата: `0` — всё валидно, `1` — есть нарушения, `2` — ошибка
входа/аргументов.

### Форматы отчётов

- `text` (по умолчанию) — человекочитаемый список нарушений с номерами
  правил (У1-1, Main07-1 и т.д.) и номерами строк XML;
- `json` — полный машинный отчёт;
- `sarif` — SARIF 2.1.0, загружается в GitHub code scanning через
  `github/code-scanning` (каждый assert — отдельное правило
  `SEMD-SCH-NNNN`, XSD-ошибки — `SEMD-XSD`).

## GitHub Action

Composite-экшен проверяет файлы в репозитории и кладёт SARIF в
Security → Code scanning:

```yaml
name: validate-semd
on:
  pull_request:
    paths:
      - "**.xml"

permissions:
  security-events: write
  contents: read

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: iamrasch/semd-validator@v0.1.0
```

Пример workflow с загрузкой SARIF:

```yaml
- name: Validate СЭМД
  run: |
    pip install .
    semd-validate $(git ls-files '*.xml') --format sarif > semd.sarif || true
- name: Upload SARIF
  uses: github/codeql-action/upload-sarif@v3
  with:
    sarif_file: semd.sarif
```

## Данные

В состав пакета включены официальные материалы Портала
оперативного взаимодействия участников ЕГИСЗ
(https://portal.egisz.rosminzdrav.ru):

- XSD-схемы и schematron из комплектов руководств по реализации
  СЭМД 262 (ред. 1, v=2) и 282 (ред. 1, v=3);
- эталонные XML-примеры (АГ и СД) — используются как тесты.

Перед включением в пакет файлы проходят две нейтрализующие правки
(скрипт `scripts/prepare_data.py`, см. его docstring):

1. пути `schemaLocation` в Windows-стиле (`coreschemas\...`) заменяются
   на прямые — иначе libxml2 не находит включаемые схемы;
2. у ограничений с `enumeration` на базе типа `cs` базовый тип
   заменяется на `xsd:token` — паттерн базового типа `[^/s]+`
   формально несовместим со значениями вида `application/dicom`,
   а enumeration уже фиксирует допустимые значения, поэтому для
   валидации документа замена эквивалентна.

Ограничения на базе `uid` не трогаются.

## Ограничения

- Движок XPath покрывает подмножество, которое встречается в
  официальных правилах; при `parse_errors > 0` в статистике (`--stats`)
  стоит проверить, не появилось ли в новых редакциях правил
  неподдерживаемых конструкций.
- Схемы и правила привязаны к редакциям 1 комплектов 262/282; при
  выходе новых редакций данные обновляются через
  `scripts/prepare_data.py`.

## Демонстрация для заказчика

В папке [`demo/`](demo/) лежат готовые файлы для живого показа:
четыре валидных эталона и четыре с заложенными нарушениями (каждое
ловится и XSD, и schematron-правилом с номером из руководства).
Запуск — вкладка **Actions** → workflow **«Validate СЭМД (ручной
запуск)»** → **Run workflow**; отчёт печатается в логе и прикладывается
артефактом. Подробности — в [demo/README.md](demo/README.md).

## Разработка

```bash
python -m venv .venv
.venv/bin/pip install -e ".[dev]"
.venv/bin/pytest
```

## Лицензия

MIT (код). Включаемые XSD/schematron — официальные материалы Портала
ЕГИСЗ; см. раздел «Данные».
