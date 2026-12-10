from pathlib import Path
import sys
import re
from typing import Sequence

ROOT: Sequence[Path] = Path(__file__).resolve().parents[1]
ENTRY: Sequence[Path] = ROOT / sys.argv[1]
OUTPUT: Sequence[Path] = ROOT / sys.argv[2]

INCLUDE_PATTERN: re.Pattern = re.compile(
    pattern=r"^[ \t]*#include[ \t]+([^\r\n]+)$",
    flags=re.MULTILINE,
)

SPACE_PATTERN: re.Pattern = re.compile(
    pattern=r'--\[(?P<comment_eq>=*)\[.*?\](?P=comment_eq)\]'
            r'|--[^\r\n]*'
            r'|"(?:\\.|[^"\\])*"'
            r"|'(?:\\.|[^'\\])*'"
            r'|\[(?P<string_eq>=*)\[.*?\](?P=string_eq)\]',
    flags=re.DOTALL
)


def _resolve_includes(path: Path, stack: tuple[Path, ...] = ()) -> str:
    """Recursively resolves PICO-8 include directives."""
    path: Path = path.resolve()

    if path in stack:
        raise RuntimeError(f"Circular include: {path}")

    source: str = path.read_text(encoding="utf-8")

    def _replace(match: re.Match) -> str:
        include: str = match.group(1).strip()
        base: Path = ROOT if include.startswith("./") else path.parent
        include_path: Path = (base / include).resolve()

        return _resolve_includes(path=include_path, stack=(*stack, path))

    return INCLUDE_PATTERN.sub(repl=_replace, string=source)


def _clean_space(source: str) -> str:
    """Removes Lua comments and empty lines."""

    def _replace(match: re.Match) -> str:
        value: str = match.group(0)

        if value.startswith("--"):
            return " " + "\n" * value.count("\n")

        return value

    source: str = SPACE_PATTERN.sub(_replace, source)

    return "\n".join(line.rstrip() for line in source.splitlines() if line.strip())


def build() -> None:
    """Generates a self-contained PICO-8 Lua file."""
    source: str = _resolve_includes(path=ENTRY)
    source = _clean_space(source=source)

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text(source, encoding="utf-8")


if __name__ == "__main__":
    build()
