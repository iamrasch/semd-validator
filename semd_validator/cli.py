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
                exit_code = 1
        else:
            if not r.ok:
                exit_code = 1
            elif not r.coverage_ok and exit_code == 0:
                # нарушения не найдены, но движок не покрыл часть правил:
                # «валидно» утверждать нельзя
                exit_code = 3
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
