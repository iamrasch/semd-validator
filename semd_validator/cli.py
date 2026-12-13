"""CLI: semd-validate."""

from __future__ import annotations

import argparse
import sys

from . import __version__
from .report import render_json, render_sarif, render_text
from .validate import validate_file


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="semd-validate",
        description="Валидатор СЭМД 262/282 (XSD + schematron, "
                    "правила Портала ЕГИСЗ).",
    )
    p.add_argument("files", nargs="+", metavar="FILE",
                   help="XML-файлы СЭМД для проверки")
    p.add_argument("--type", choices=["262", "282"], default=None,
                   help="принудительно указать вид СЭМД (по умолчанию "
                        "определяется по templateId/коду)")
    p.add_argument("--format", choices=["text", "json", "sarif"],
                   default="text", help="формат отчёта (по умолчанию text)")
    p.add_argument("--no-xsd", action="store_true",
                   help="пропустить XSD-валидацию")
    p.add_argument("--no-schematron", action="store_true",
                   help="пропустить schematron-проверки")
    p.add_argument("--max-failures", type=int, default=None, metavar="N",
                   help="ограничить число показываемых нарушений schematron "
                        "на файл в текстовом отчёте (json/sarif всегда полные)")
    p.add_argument("--not-mandatory", "--remd-gaps-only",
                   dest="not_mandatory", action="store_true",
                   help="показать только нарушения вне обязательности и "
                        "подтверждённо пропущенные при регистрации "
                        "(--remd-gaps-only — устаревший синоним)")
    p.add_argument("--strict", action="store_true",
                   help="считать некритичные замечания ошибкой (код 4)")
    p.add_argument("--stats", action="store_true",
                   help="показывать статистику прогона (text)")
    p.add_argument("--quiet", "-q", action="store_true",
                   help="только код возврата, без отчёта")
    p.add_argument("--version", action="version",
                   version=f"semd-validator {__version__}")
    return p


def main(argv=None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.max_failures is not None and args.max_failures < 1:
        parser.error("--max-failures должен быть >= 1")
    results = []
    exit_code = 0
    rank = {0: 0, 4: 1, 3: 2, 1: 3}

    def raise_to(code: int, current: int) -> int:
        return code if rank[code] > rank[current] else current

    for path in args.files:
        r = validate_file(
            path,
            doc_type=args.type,
            use_xsd=not args.no_xsd,
            use_schematron=not args.no_schematron,
        )
        results.append(r)
        if args.not_mandatory:
            if r.flagged_failures:
                exit_code = raise_to(1, exit_code)
        else:
            if r.status == "invalid":
                exit_code = raise_to(1, exit_code)
            elif r.status == "incomplete":
                exit_code = raise_to(3, exit_code)
            elif r.status == "valid_with_warnings" and args.strict:
                exit_code = raise_to(4, exit_code)
    if not args.quiet:
        if args.format == "json":
            print(render_json(results))
        elif args.format == "sarif":
            print(render_sarif(results))
        else:
            print(render_text(results, show_stats=args.stats,
                              max_failures=args.max_failures or 50,
                              flagged_only=args.not_mandatory))
    return exit_code


if __name__ == "__main__":
    sys.exit(main())
