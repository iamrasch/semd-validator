"""Мини-движок XPath (подмножество XPath 1.0/2.0) поверх lxml.

Официальные schematron-правила СЭМД 262/282 используют конструкции,
которых нет в XPath 1.0 libxml2: ``matches()``, ``if/then/else``,
сравнения с последовательностями литералов (``@codeSystem=['a','b']``),
юнионы в контекстах. Этот модуль разбирает выражения в AST и вычисляет
их по дереву lxml вручную.

Поддерживается подмножество, которое встречается в правилах:
    or/and/not, if-then-else, count/exists/string-length/substring/
    matches/last/position/number/string, арифметика (+ - * div mod),
    сравнения (= != <= >= < >), пути с шагами child и
    descendant-or-self, предикаты (в т.ч. позиционные), юнионы,
    префиксы пространств имён, последовательности литералов.
"""

from __future__ import annotations

import math
import re
from dataclasses import dataclass, field

# Пространство имён по умолчанию для СЭМД (CDA R2).
CDA_NS = "urn:hl7-org:v3"

# Базовая карта префиксов; дополняется из <ns> схемы schematron.
BASE_NAMESPACES = {
    "xsi": "http://www.w3.org/2001/XMLSchema-instance",
    "xml": "http://www.w3.org/XML/1998/namespace",
}


# ---------------------------------------------------------------------------
# Значения
# ---------------------------------------------------------------------------
# Значение: ("b", bool) | ("n", float) | ("s", str) | ("e", element) | ("a", attr)
# attr — кортеж ("a", element, имя_атрибута_в_clark_форме)


def node_string_value(node) -> str:
    if node[0] == "b":
        return "true" if node[1] else "false"
    if node[0] == "n":
        return num_to_string(node[1])
    if node[0] == "s":
        return node[1]
    if node[0] == "a":
        return node[1].attrib.get(node[2], "")
    el = node[1]
    if hasattr(el, "itertext"):
        return "".join(el.itertext())
    return ""


def num_to_string(v: float) -> str:
    if v != v:  # NaN
        return "NaN"
    if v == int(v) and abs(v) < 1e15:
        return str(int(v))
    return repr(round(v, 10))


def to_number(node) -> float:
    s = node_string_value(node).strip()
    if not _NUM_RE.match(s):
        return float("nan")
    try:
        return float(s)
    except ValueError:
        return float("nan")


def _xpath_round(v: float) -> float:
    """round() по XPath: половина округляется вверх, NaN остаётся NaN."""
    if v != v or math.isinf(v):
        return v
    return math.floor(v + 0.5)


def truthy(seq) -> bool:
    if not seq:
        return False
    if len(seq) == 1:
        return truthy_item(seq[0])
    return any(truthy_item(x) for x in seq)


def truthy_item(node) -> bool:
    if node[0] == "b":
        return node[1]
    if node[0] == "n":
        return node[1] != 0 and node[1] == node[1]
    if node[0] == "s":
        return node[1] != ""
    return True  # узел


def seq_string_value(seq) -> str:
    return "".join(node_string_value(x) for x in seq)


_NUM_RE = re.compile(r"^-?\d+(\.\d*)?([eE][+-]?\d+)?$")


def _is_number_string(s: str) -> bool:
    return bool(_NUM_RE.match(s.strip()))


def _values_equal(a, b) -> bool:
    na, nb = to_number(a), to_number(b)
    sa, sb = node_string_value(a), node_string_value(b)
    if _is_number_string(sa) and _is_number_string(sb):
        return na == nb
    return sa == sb


def _compare(op: str, left, right) -> bool:
    """Сравнение последовательностей (семантика XPath 2.0, упрощённая)."""
    if not left or not right:
        # XPath 1.0/2.0: сравнение с пустой последовательностью ложно
        # для любого оператора, включая !=.
        return False
    if op == "=":
        return any(_values_equal(a, b) for a in left for b in right)
    if op == "!=":
        return any(not _values_equal(a, b) for a in left for b in right)
    for a in left:
        for b in right:
            na, nb = to_number(a), to_number(b)
            x, y = ((na, nb) if na == na and nb == nb
                    else (node_string_value(a), node_string_value(b)))
            if {"<": x < y, "<=": x <= y,
                ">": x > y, ">=": x >= y}[op]:
                return True
    return False


# ---------------------------------------------------------------------------
# Токенизатор
# ---------------------------------------------------------------------------

_TOKEN_RE = re.compile(r"""
    (?P<ws>\s+)
  | (?P<string>"[^"]*"|'[^']*')
  | (?P<atname>@(?:[A-Za-z_][\w.-]*(?::[A-Za-z_][\w.-]*)?|\*))
  | (?P<name>[A-Za-z_][\w.-]*(?::[A-Za-z_][\w.-]*)?)
  | (?P<number>\d+(?:\.\d*)?)
  | (?P<op>::|[!=<>]=|[-+*/|(),\[\].<>=])
""", re.VERBOSE)


class Token:
    __slots__ = ("kind", "value")

    def __init__(self, kind, value):
        self.kind = kind
        self.value = value

    def __repr__(self):
        return f"Token({self.kind}, {self.value!r})"


def tokenize(expr: str):
    tokens = []
    pos = 0
    n = len(expr)
    while pos < n:
        m = _TOKEN_RE.match(expr, pos)
        if not m:
            raise SyntaxError(
                f"xpath: неожиданный символ {expr[pos]!r} в {expr!r}")
        pos = m.end()
        kind = m.lastgroup
        if kind == "ws":
            continue
        tokens.append(Token(kind, m.group()))
    return tokens


# ---------------------------------------------------------------------------
# AST
# ---------------------------------------------------------------------------

@dataclass
class Literal:
    kind: str   # "s" | "n"
    value: object


@dataclass
class Seq:
    items: list  # список выражений-литералов/значений


@dataclass
class PathStep:
    axis: str            # "child" | "descendant-or-self" | "attribute"
    name: tuple | None   # (uri|None, local) или None для "*"
    predicates: list = field(default_factory=list)


@dataclass
class Path:
    steps: list
    absolute: bool = False


@dataclass
class Union:
    left: object
    right: object


@dataclass
class Call:
    name: str
    args: list


@dataclass
class Not:
    expr: object


@dataclass
class If:
    cond: object
    then: object
    else_: object


@dataclass
class And:
    left: object
    right: object


@dataclass
class Or:
    left: object
    right: object


@dataclass
class Compare:
    op: str
    left: object
    right: object


@dataclass
class Negate:
    expr: object


@dataclass
class BinaryArith:
    op: str
    left: object
    right: object


# ---------------------------------------------------------------------------
# Парсер
# ---------------------------------------------------------------------------

_NAME_RE = re.compile(r"^([A-Za-z_][\w.-]*):([A-Za-z_][\w.-]*)$")
_CMP_OPS = ("=", "!=", "<=", ">=", "<", ">")
_FUNC_NAMES = ("count", "exists", "string-length", "substring", "matches",
               "last", "position", "number", "string")


class Parser:
    def __init__(self, expr: str, namespaces: dict):
        self.tokens = tokenize(expr)
        self.pos = 0
        self.namespaces = dict(BASE_NAMESPACES)
        self.namespaces.update(namespaces)
        self.namespaces.setdefault("", CDA_NS)

    def peek(self, offset=0):
        idx = self.pos + offset
        return self.tokens[idx] if idx < len(self.tokens) else None

    def next(self):
        tok = self.peek()
        if tok is None:
            raise SyntaxError("xpath: неожиданный конец выражения")
        self.pos += 1
        return tok

    def accept(self, kind, value=None):
        tok = self.peek()
        if tok and tok.kind == kind and (value is None or tok.value == value):
            self.pos += 1
            return tok
        return None

    def expect(self, kind, value=None):
        tok = self.accept(kind, value)
        if tok is None:
            got = self.peek()
            raise SyntaxError(
                f"xpath: ожидался {value or kind}, получен "
                f"{got.value if got else 'конец выражения'}")
        return tok

    def resolve_name(self, raw: str):
        m = _NAME_RE.match(raw)
        if m:
            prefix, local = m.group(1), m.group(2)
            uri = self.namespaces.get(prefix)
            if uri is None:
                raise SyntaxError(f"xpath: неизвестный префикс {prefix!r}")
            return uri, local
        return self.namespaces.get(""), raw

    def resolve_attr_name(self, raw: str):
        """Имя атрибута: без префикса — без пространства имён (XML-семантика)."""
        m = _NAME_RE.match(raw)
        if m:
            prefix, local = m.group(1), m.group(2)
            uri = self.namespaces.get(prefix)
            if uri is None:
                raise SyntaxError(f"xpath: неизвестный префикс {prefix!r}")
            return uri, local
        return None, raw

    # -- грамматика -------------------------------------------------------
    def parse(self):
        node = self.parse_or()
        if self.peek() is not None:
            raise SyntaxError(f"xpath: лишний хвост {self.peek().value!r}")
        return node

    def parse_or(self):
        node = self.parse_and()
        while self.accept("name", "or"):
            node = Or(node, self.parse_and())
        return node

    def parse_and(self):
        node = self.parse_comparison()
        while self.accept("name", "and"):
            node = And(node, self.parse_comparison())
        return node

    def parse_comparison(self):
        node = self.parse_additive()
        tok = self.peek()
        if tok and tok.kind == "op" and tok.value in _CMP_OPS:
            self.next()
            nxt = self.peek()
            if nxt and nxt.kind == "op" and nxt.value == "[":
                # последовательность литералов: =['a','b',...]
                right = self._parse_seq()
            else:
                right = self.parse_additive()
            return Compare(tok.value, node, right)
        return node

    def _parse_seq(self):
        self.expect("op", "[")
        items = [self.parse_or()]
        while self.accept("op", ","):
            items.append(self.parse_or())
        self.expect("op", "]")
        return Seq(items)

    def parse_additive(self):
        node = self.parse_multiplicative()
        while True:
            tok = self.peek()
            if tok and tok.kind == "op" and tok.value in ("+", "-"):
                self.next()
                node = BinaryArith(
                    tok.value, node, self.parse_multiplicative())
            else:
                return node

    def parse_multiplicative(self):
        node = self.parse_unary()
        while True:
            tok = self.peek()
            if tok and tok.kind == "op" and tok.value == "*":
                self.next()
                node = BinaryArith("*", node, self.parse_unary())
            elif tok and tok.kind == "name" and tok.value in ("div", "mod"):
                self.next()
                node = BinaryArith(tok.value, node, self.parse_unary())
            else:
                return node

    def parse_unary(self):
        if self.accept("op", "-"):
            return Negate(self.parse_unary())
        return self.parse_primary()

    def parse_primary(self):
        tok = self.peek()
        if tok is None:
            raise SyntaxError("xpath: неожиданный конец выражения")

        if tok.kind == "string":
            self.next()
            return Literal("s", tok.value[1:-1])
        if tok.kind == "number":
            self.next()
            return Literal("n", float(tok.value))
        if tok.kind == "op" and tok.value == "(":
            self.next()
            node = self.parse_or()
            self.expect("op", ")")
            return node
        if tok.kind == "op" and tok.value == "/":
            return self.parse_path()
        if tok.kind == "op" and tok.value == ".":
            return self.parse_path()
        if tok.kind == "atname":
            return self.parse_path()
        if tok.kind == "op" and tok.value == "*":
            return self.parse_path()
        if tok.kind == "name":
            if tok.value in ("not", "if") and self._peek_is_op("("):
                self.next()
                if tok.value == "not":
                    self.expect("op", "(")
                    node = Not(self.parse_or())
                    self.expect("op", ")")
                    return node
                self.expect("op", "(")
                cond = self.parse_or()
                self.expect("op", ")")
                self.expect("name", "then")
                then = self.parse_or()
                self.expect("name", "else")
                else_ = self.parse_or()
                return If(cond, then, else_)
            if tok.value in _FUNC_NAMES and self._peek_is_op("("):
                self.next()
                self.expect("op", "(")
                args = []
                nxt = self.peek()
                if not (nxt and nxt.kind == "op" and nxt.value == ")"):
                    args.append(self.parse_or())
                    while self.accept("op", ","):
                        args.append(self.parse_or())
                self.expect("op", ")")
                return Call(tok.value, args)
            return self.parse_path()
        raise SyntaxError(f"xpath: неожиданный токен {tok.value!r}")

    def _peek_is_op(self, value):
        tok = self.peek(1)
        return bool(tok and tok.kind == "op" and tok.value == value)

    # -- пути ---------------------------------------------------------------
    def parse_path(self):
        absolute = False
        tok = self.peek()
        if tok and tok.kind == "op" and tok.value == "/":
            self.next()
            absolute = True
            if self.peek() is None:
                # контекст "/" — узел документа
                return Path([], absolute=True)
            if self.accept("op", "/"):
                # //x — это /descendant-or-self::node()/child::x
                first = PathStep("descendant-or-self", None)
                steps = [first, self._parse_step("child")]
                return self._parse_path_rest(Path(steps, absolute=absolute))
            else:
                first = self._parse_step("child")
        else:
            first = self._parse_step("child")
        return self._parse_path_rest(Path([first], absolute=absolute))

    def _parse_path_rest(self, path: Path):
        while True:
            tok = self.peek()
            if tok and tok.kind == "op" and tok.value == "/":
                self.next()
                if self.accept("op", "/"):
                    path.steps.append(PathStep("descendant-or-self", None))
                    path.steps.append(self._parse_step("child"))
                else:
                    path.steps.append(self._parse_step("child"))
            elif tok and tok.kind == "op" and tok.value == "|":
                self.next()
                return Union(path, self.parse_path())
            else:
                return path

    def _parse_step(self, axis):
        tok = self.peek()
        if tok is None:
            raise SyntaxError("xpath: неожиданный конец пути")
        if tok.kind == "atname":
            self.next()
            raw = tok.value[1:]
            step = PathStep(
                "attribute",
                None if raw == "*" else self.resolve_attr_name(raw))
            step.predicates = self._parse_predicates()
            return step
        if tok.kind == "op" and tok.value == "*":
            self.next()
            step = PathStep(axis, None)
            step.predicates = self._parse_predicates()
            return step
        if tok.kind == "op" and tok.value == ".":
            self.next()
            if self.accept("op", "."):
                step = PathStep("parent", None)
            else:
                step = PathStep("self", None)
            step.predicates = self._parse_predicates()
            return step
        if tok.kind == "name":
            self.next()
            step = PathStep(axis, self.resolve_name(tok.value))
            step.predicates = self._parse_predicates()
            return step
        raise SyntaxError(f"xpath: неожиданный токен шага {tok.value!r}")

    def _parse_predicates(self):
        preds = []
        while True:
            tok = self.peek()
            if tok and tok.kind == "op" and tok.value == "[":
                self.next()
                preds.append(self.parse_or())
                self.expect("op", "]")
            else:
                return preds


# ---------------------------------------------------------------------------
# Вычисление
# ---------------------------------------------------------------------------

def parse(expr: str, namespaces: dict):
    return Parser(expr, namespaces).parse()


def evaluate(expr, context_nodes, position=1, last=None):
    """Вычисляет выражение. Возвращает последовательность значений."""
    if last is None:
        last = len(context_nodes)

    if isinstance(expr, Literal):
        if expr.kind == "s":
            return [("s", expr.value)]
        return [("n", float(expr.value))]

    if isinstance(expr, Seq):
        out = []
        for item in expr.items:
            out.extend(evaluate(item, context_nodes, position, last))
        return out

    if isinstance(expr, Path):
        nodes = evaluate_path(expr, context_nodes)
        return [n if isinstance(n, tuple) else ("e", n) for n in nodes]

    if isinstance(expr, Union):
        return (evaluate(expr.left, context_nodes, position, last)
                + evaluate(expr.right, context_nodes, position, last))

    if isinstance(expr, Or):
        return [("b",
                 truthy(evaluate(expr.left, context_nodes, position, last))
                 or truthy(evaluate(expr.right, context_nodes, position, last)))]

    if isinstance(expr, And):
        return [("b",
                 truthy(evaluate(expr.left, context_nodes, position, last))
                 and truthy(evaluate(expr.right, context_nodes, position, last)))]

    if isinstance(expr, Not):
        return [("b", not truthy(evaluate(expr.expr, context_nodes,
                                           position, last)))]

    if isinstance(expr, If):
        if truthy(evaluate(expr.cond, context_nodes, position, last)):
            return evaluate(expr.then, context_nodes, position, last)
        return evaluate(expr.else_, context_nodes, position, last)

    if isinstance(expr, Compare):
        left = evaluate(expr.left, context_nodes, position, last)
        right = evaluate(expr.right, context_nodes, position, last)
        return [("b", _compare(expr.op, left, right))]

    if isinstance(expr, Negate):
        val = evaluate(expr.expr, context_nodes, position, last)
        return [("n", -to_number(val[0]) if val else float("nan"))]

    if isinstance(expr, BinaryArith):
        lv = evaluate(expr.left, context_nodes, position, last)
        rv = evaluate(expr.right, context_nodes, position, last)
        a = to_number(lv[0]) if lv else float("nan")
        b = to_number(rv[0]) if rv else float("nan")
        if expr.op == "+":
            return [("n", a + b)]
        if expr.op == "-":
            return [("n", a - b)]
        if expr.op == "*":
            return [("n", a * b)]
        if expr.op == "div":
            if b == 0:
                if a == 0 or a != a:
                    return [("n", float("nan"))]
                return [("n", math.copysign(float("inf"), a))]
            return [("n", a / b)]
        if expr.op == "mod":
            return [("n", math.fmod(a, b) if b != 0 else float("nan"))]
        raise RuntimeError(f"xpath: неизвестная арифметика {expr.op}")

    if isinstance(expr, Call):
        return _eval_call(expr, context_nodes, position, last)

    raise RuntimeError(f"xpath: неподдерживаемый узел {type(expr).__name__}")


def evaluate_path(path, context_nodes):
    """Вычисляет путь по дереву lxml; возвращает список узлов."""
    if isinstance(path, Union):
        return _document_order(_dedupe(
            evaluate_path(path.left, context_nodes)
            + evaluate_path(path.right, context_nodes)))
    if path.absolute:
        # Абсолютный путь отсчитывается от корня документа, а не от
        # контекстного узла (иначе //x внутри assert ищет в поддереве).
        el = _element_of(context_nodes[0])
        if isinstance(el, DocRoot):
            current = [el]
        else:
            tree = getattr(el, "getroottree", lambda: None)()
            root = tree.getroot() if tree is not None else el
            current = [DocRoot(root)]
    else:
        current = list(context_nodes)
    if not path.steps:
        return current

    for step in path.steps:
        current = _apply_step(step, current)
    return current


def _element_of(node):
    return node[1] if isinstance(node, tuple) else node


def _dedupe(nodes):
    """Убирает повторы (узлы сравниваются по идентичности)."""
    seen = set()
    out = []
    for node in nodes:
        if isinstance(node, tuple):
            key = ("a", id(node[1]), node[2])
        else:
            key = ("e", id(node))
        if key in seen:
            continue
        seen.add(key)
        out.append(node)
    return out


def _document_order(nodes):
    """Сортирует узлы в порядке документа (для union и parent)."""
    if len(nodes) < 2:
        return nodes
    el = _element_of(nodes[0])
    tree = getattr(el, "getroottree", lambda: None)()
    if tree is None:
        return nodes
    index = {id(e): i for i, e in enumerate(tree.getroot().iter())}
    return sorted(nodes, key=lambda n: index.get(id(_element_of(n)), -1))


class DocRoot:
    """Виртуальный узел корня документа.

    В ISO Schematron контексты (например ``ClinicalDocument`` или
    ``//code[...]``) вычисляются от узла документа, а не от корневого
    элемента; lxml такой узел не отдаёт, поэтому используем обёртку.
    """

    __slots__ = ("_root",)

    def __init__(self, root):
        self._root = root

    @property
    def tag(self):
        return None

    @property
    def attrib(self):
        return {}

    def __iter__(self):
        return iter([self._root])

    def iter(self):
        return self._root.iter()


def _match_name(node, name):
    if isinstance(node, tuple):  # атрибут
        if name is None:
            return True
        uri, local = name
        key = f"{{{uri}}}{local}" if uri else local
        return node[2] == key
    tag = getattr(node, "tag", None)
    if name is None:
        # node(): элементы, а также узел документа; комментарии и PI — нет
        return tag is None or isinstance(tag, str)
    if not isinstance(tag, str):
        return False
    uri, local = name
    if uri:
        return tag == f"{{{uri}}}{local}"
    return tag == local and not tag.startswith("{")


def _apply_step(step: PathStep, nodes):
    out = []
    for node in nodes:
        matched = _axis(step.axis, step.name, node)
        for pred in step.predicates:
            matched = _apply_predicate(matched, pred)
        out.extend(matched)
    out = _dedupe(out)
    if step.axis == "parent":
        out = _document_order(out)
    return out


def _axis(axis, name, node):
    """Результат одного шага оси для одного контекстного узла."""
    if axis == "attribute":
        el = _element_of(node)
        if not hasattr(el, "attrib"):
            return []
        items = [("a", el, key) for key in el.attrib]
        return [x for x in items if _match_name(x, name)]
    if axis == "self":
        return [node] if _match_name(node, name) else []
    if axis == "parent":
        el = _element_of(node)
        parent = el.getparent() if hasattr(el, "getparent") else None
        if parent is None:
            return []
        return [parent] if _match_name(parent, name) else []

    el = _element_of(node)
    if axis == "child":
        try:
            candidates = list(el)
        except TypeError:
            return []
    else:  # descendant-or-self
        if isinstance(el, DocRoot):
            candidates = [el] + list(el.iter())
        elif hasattr(el, "iter"):
            candidates = list(el.iter())  # iter() уже включает сам узел
        else:
            candidates = [el]
    return [c for c in candidates if _match_name(c, name)]


def _apply_predicate(nodes, pred):
    """Предикат применяется к списку узлов одного родителя.

    Числовой результат сравнивается с позицией (XPath), иначе —
    эффективное булево значение.
    """
    out = []
    total = len(nodes)
    for i, node in enumerate(nodes, 1):
        seq = evaluate(pred, [node], position=i, last=total)
        if len(seq) == 1 and isinstance(seq[0], tuple) and seq[0][0] == "n":
            ok = seq[0][1] == i
        else:
            ok = truthy(seq)
        if ok:
            out.append(node)
    return out


def _eval_call(call: Call, context_nodes, position, last):
    name = call.name
    if name == "count":
        return [("n", float(len(evaluate(
            call.args[0], context_nodes, position, last))))]
    if name == "exists":
        return [("b", bool(evaluate(
            call.args[0], context_nodes, position, last)))]
    if name == "string-length":
        val = evaluate(call.args[0], context_nodes, position, last)
        return [("n", float(len(seq_string_value(val))))]
    if name == "substring":
        val = evaluate(call.args[0], context_nodes, position, last)
        s = seq_string_value(val)
        start = _xpath_round(to_number(evaluate(
            call.args[1], context_nodes, position, last)[0]))
        if len(call.args) > 2:
            ln = _xpath_round(to_number(evaluate(
                call.args[2], context_nodes, position, last)[0]))
            if start != start or ln != ln:
                return [("s", "")]
            # символы с позицией p: start <= p < start + length
            return [("s", "".join(
                ch for p, ch in enumerate(s, 1)
                if p >= start and p < start + ln))]
        if start != start:
            return [("s", "")]
        return [("s", "".join(
            ch for p, ch in enumerate(s, 1) if p >= start))]
    if name == "matches":
        val = evaluate(call.args[0], context_nodes, position, last)
        s = seq_string_value(val)
        pat_seq = evaluate(call.args[1], context_nodes, position, last)
        pattern = seq_string_value(pat_seq)
        flags = 0
        if len(call.args) > 2:
            flag_text = seq_string_value(evaluate(
                call.args[2], context_nodes, position, last))
            if "i" in flag_text:
                flags |= re.IGNORECASE
            if "m" in flag_text:
                flags |= re.MULTILINE
            if "s" in flag_text:
                flags |= re.DOTALL
            if "x" in flag_text:
                flags |= re.VERBOSE
            if "q" in flag_text:
                pattern = re.escape(pattern)
        if not (flags & re.VERBOSE):  # в XPath-шаблоне $ — конец строки
            pattern = pattern.replace("\\$", "\x00").replace("$", "\\Z") \
                             .replace("\x00", "\\$")
        try:
            # fn:matches — поиск подстроки, а не полное совпадение
            return [("b", re.search(pattern, s, flags) is not None)]
        except re.error:
            raise RuntimeError(f"xpath: некорректный regex {pattern!r}")
    if name == "last":
        return [("n", float(last))]
    if name == "position":
        return [("n", float(position))]
    if name == "number":
        val = evaluate(call.args[0], context_nodes, position, last)
        return [("n", to_number(val[0]) if val else float("nan"))]
    if name == "string":
        val = evaluate(call.args[0], context_nodes, position, last)
        return [("s", seq_string_value(val))]
    raise RuntimeError(f"xpath: неизвестная функция {name}()")
