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
