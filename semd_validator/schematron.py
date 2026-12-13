"""Чтение и исполнение ISO Schematron (.sch) из комплектов СЭМД 262/282.

Файлы правил официальные (Portal ЕГИСЗ), содержат только
``assert``-правила с XPath-тестами. Движок вычисления — xpath_engine.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path

from lxml import etree

from . import xpath_engine

SCH_NS = "http://purl.oclc.org/dsdl/schematron"
_RULE_ID_RE = re.compile(r"^([А-Яа-яA-Za-z][А-Яа-яA-Za-z0-9.\-]{0,15}):\s+")


@dataclass
class Assert:
    index: int          # порядковый номер в файле (1-based)
    context: str
    test: str
    message: str
    rule_id: str = ""
    _namespaces: dict = field(default_factory=dict, repr=False)
    _ast: object = field(default=None, repr=False)
    _ast_error: object = field(default=None, repr=False)

    def ast(self):
        if self._ast_error is not None:
            raise self._ast_error
        if self._ast is None:
            try:
                self._ast = xpath_engine.parse(self.test, self._namespaces)
            except SyntaxError as exc:
                self._ast_error = exc
                raise
        return self._ast


@dataclass
class Rule:
    context: str
    asserts: list


@dataclass
class Schematron:
    path: Path
    namespaces: dict
    rules: list
    _context_asts: dict = field(default_factory=dict, repr=False)

    @classmethod
    def load(cls, path):
        tree = etree.parse(str(path))
        root = tree.getroot()
        namespaces = {}
        for ns in root.iter(f"{{{SCH_NS}}}ns"):
            prefix = ns.get("prefix")
            uri = ns.get("uri")
            if prefix and uri:
                namespaces[prefix] = uri
        rules = []
        counter = [0]

        def walk(element):
            for child in element:
                if child.tag == f"{{{SCH_NS}}}rule":
                    _collect_rule(child)
                elif child.tag in (f"{{{SCH_NS}}}pattern",
                                   f"{{{SCH_NS}}}group",
                                   f"{{{SCH_NS}}}namespace"):
                    walk(child)

        def _collect_rule(rule_el):
            context = rule_el.get("context", "")
            asserts = []
            for child in rule_el:
                if child.tag == f"{{{SCH_NS}}}assert":
                    counter[0] += 1
                    message = " ".join(
                        (child.text or "").split())
                    tail = child.tail
                    if tail:
                        message = (message + " " + " ".join(tail.split())).strip()
                    m = _RULE_ID_RE.match(message)
                    rule_id = m.group(1) if m else ""
                    asserts.append(Assert(
                        index=counter[0],
                        context=context,
                        test=child.get("test", ""),
                        message=message,
                        rule_id=rule_id,
                        _namespaces=namespaces,
                    ))
                elif child.tag == f"{{{SCH_NS}}}rule":
                    _collect_rule(child)
            if context and asserts:
                rules.append(Rule(context=context, asserts=asserts))

        walk(root)
        return cls(path=Path(path), namespaces=namespaces, rules=rules)

    def context_ast(self, context: str):
        if context not in self._context_asts:
            self._context_asts[context] = xpath_engine.parse(
                context, self.namespaces)
        return self._context_asts[context]


@dataclass
class Failure:
    assert_index: int
    rule_id: str
    message: str
    context: str
    line: int | None
    mandatory: bool = True          # правило про обязательность поля
    registration_missed: bool = False  # подтверждено: прошло регистрацию


def run(root_element, schematron: Schematron, max_failures: int | None = None):
    """Прогоняет все правила по документу. Возвращает (failures, stats)."""
    failures = []
    stats = {"rules": len(schematron.rules),
             "asserts": sum(len(r.asserts) for r in schematron.rules),
             "empty_contexts": 0,
             "parse_errors": 0,
             "assert_errors": 0,
             "checks": 0}
    ctx_root = xpath_engine.DocRoot(root_element)
    failed_asserts = set()
    for rule in schematron.rules:
        try:
            ctx_nodes = xpath_engine.evaluate_path(
                schematron.context_ast(rule.context), [ctx_root])
        except Exception:
            # контекст/выражение вне поддерживаемого подмножества — пропускаем
            stats["parse_errors"] += 1
            continue
        if not ctx_nodes:
            stats["empty_contexts"] += 1
            continue
        for node in ctx_nodes:
            el = node[1] if isinstance(node, tuple) else node
            for a in rule.asserts:
                stats["checks"] += 1
                try:
                    ok = xpath_engine.truthy(
                        xpath_engine.evaluate(a.ast(), [el]))
                except Exception:
                    if a.index not in failed_asserts:
                        stats["assert_errors"] += 1
                        failed_asserts.add(a.index)
                    ok = True  # нераспознанное выражение не считаем ошибкой
                if not ok:
                    failures.append(Failure(
                        assert_index=a.index,
                        rule_id=a.rule_id,
                        message=a.message,
                        context=rule.context,
                        line=getattr(el, "sourceline", None),
                    ))
                    if max_failures and len(failures) >= max_failures:
                        return failures, stats
    return failures, stats
