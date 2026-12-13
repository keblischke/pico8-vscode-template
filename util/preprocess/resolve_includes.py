from argparse import ArgumentParser
from pathlib import Path
import re


INCLUDE_PATTERN: re.Pattern[str] = re.compile(
    pattern=r"^[ \t]*#include[ \t]+([^\r\n]+)$",
    flags=re.MULTILINE,
)


def resolve_includes(
    path: Path,
    stack: tuple[Path, ...] = (),
) -> str:
    """Recursively resolves PICO-8 include directives."""
    path = path.resolve()

    if path in stack:
        raise RuntimeError(f"Circular include: {path}")

    source: str = path.read_text(encoding="utf-8")

    def _replace(match: re.Match[str]) -> str:
        include_path: Path = (
            path.parent / match.group(1).strip()
        ).resolve()

        return resolve_includes(
            path=include_path,
            stack=(*stack, path),
        )

    return INCLUDE_PATTERN.sub(_replace, source)


if __name__ == "__main__":
    parser = ArgumentParser(description="Resolve PICO-8 include directives into a Lua file.")
    parser.add_argument("entry", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()

    source = resolve_includes(path=args.entry)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(source, encoding="utf-8")
