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

# только то, что не выявила регистрация в РЭМД (журнал наблюдений)
semd-validate *.xml --remd-gaps-only
```

Код возврата: `0` — всё валидно, `1` — есть нарушения, `2` — ошибка
аргументов, `3` — нарушения не найдены, но движок не смог вычислить
часть правил (вердикт неполный).

### Форматы отчётов

- `text` (по умолчанию) — человекочитаемый список нарушений с номерами
  правил (У1-1, Main07-1 и т.д.) и номерами строк XML;
- `json` — полный машинный отчёт;
- `sarif` — SARIF 2.1.0, загружается в GitHub code scanning через
  `github/codeql-action/upload-sarif` (каждый assert — отдельное правило
  `SEMD-SCH-NNNN`, XSD-ошибки — `SEMD-XSD`).

`--max-failures` ограничивает только текстовый отчёт; в JSON и SARIF
всегда попадают все нарушения.

## GitHub Action

Composite-экшен проверяет файлы репозитория; при необходимости пишет
SARIF в файл, который затем загружается в Security → Code scanning
отдельным шагом:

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
      - uses: iamrasch/semd-validator@v0.1.2
        with:
          sarif-output: semd.sarif
      - uses: github/codeql-action/upload-sarif@v3
        if: always()
        with:
          sarif_file: semd.sarif
```

Без входа `paths` проверяются все XML-файлы из `git ls-files`; `paths`
принимает glob-маски через пробел. Если файлы не найдены, экшен
завершается ошибкой, а не «успехом вхолостую».

Ручной запуск без экшена:

```yaml
- name: Validate СЭМД
  run: |
    pip install .
    git ls-files -z '*.xml' | xargs -0 semd-validate --format sarif > semd.sarif || true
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

Перед включением в пакет файлы проходят одну техническую правку
(скрипт `scripts/prepare_data.py`): пути `schemaLocation` в
Windows-стиле (`coreschemas\...`) заменяются на прямые — иначе libxml2
не находит включаемые схемы. Содержание схем и правил не меняется.

## Ограничения

- Движок XPath покрывает подмножество, которое встречается в
  официальных правилах: пути и оси `child`/`descendant-or-self`/
  `attribute`/`parent`, предикаты (включая позиционные и числовые),
  union, `*`, `@*`, сравнения (`= != < <= > >=`), `and/or/not`,
  `if/then/else`, `count/exists/string-length/substring/matches/
  number/string/last/position`, арифметика. Позиционные предикаты
  считаются по каждому родителю, как в XPath. Не поддерживаются
  `contains()`, `starts-with()`, `normalize-space()`, `local-name()`,
  `text()`, `sum()`, `tokenize()` и явные оси вида `descendant::`.
  Если в новой редакции появится такая конструкция, валидатор не
  промолчит: правило считается невычисленным, в отчёте появляется
  предупреждение, а код возврата становится `3` (в JSON —
  `coverage_ok: false`, в SARIF — результат `SEMD-COVERAGE`).
- Схемы и правила привязаны к редакциям 1 комплектов 262/282; при
  выходе новых редакций данные обновляются через
  `scripts/prepare_data.py`.

## Пробелы регистрации в РЭМД

Часть нарушений регистрация в РЭМД не выявляет — они видны только при
проверке schematron. Такие правила ведутся в
`semd_validator/data/remd_gaps.json` (журнал наблюдений, не
официальный перечень проверок РЭМД). Нарушения по этим правилам
помечаются в текстовом отчёте как «не ловит РЭМД» и выводятся отдельной
строкой; в JSON у нарушения есть `remd_gap: true`, в SARIF — тег
`remd-gap` и свойство `remdGap`.

Запись добавляется вручную по факту наблюдения:

```json
{"rule_id": "У3-21",
 "message_contains": "не менее одного [1..*] элемента entry",
 "observed": "2026-12-14",
 "note": "Документ прошёл регистрацию, нарушение найдено валидатором"}
```

`message_contains` уточняет конкретный assert, если `rule_id`
повторяется (в комплектах один номер покрывает несколько assert-ов).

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
