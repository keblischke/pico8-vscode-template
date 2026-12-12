"""Flattens PICO-8 constant tables into scalar constants."""

import re


CONST_PATTERN: re.Pattern[str] = re.compile(
    r"^[ \t]*---@const[ \t]*\r?\n"
    r"(?:[ \t]*--[^\r\n]*\r?\n)*"
    r"[ \t]*local\s+(\w+)\s*=\s*\{",
    re.MULTILINE,
)

PROTECTED_PATTERN: re.Pattern[str] = re.compile(
    r'--\[(?P<ceq>=*)\[.*?\](?P=ceq)\]'
    r'|--[^\r\n]*'
    r'|"(?:\\.|[^"\\])*"'
    r"|'(?:\\.|[^'\\])*'"
    r'|\[(?P<seq>=*)\[.*?\](?P=seq)\]',
    re.DOTALL,
)


def _strip_table_comments(source: str) -> str:
    """Replaces Lua doc comments with whitespace while preserving strings and line breaks."""
    def replace_comment(match: re.Match[str]) -> str:
        token: str = match.group()
        if token.startswith("---"):
            return re.sub(r"[^\r\n]+", " ", token)

        return token

    return PROTECTED_PATTERN.sub(replace_comment, source)


def _find_table_end(source: str, start: int) -> int:
    """Finds the closing brace of a nested table."""
    depth: int = 0
    index: int = start

    while index < len(source):
        protected: re.Match[str] = PROTECTED_PATTERN.match(source, index)
        if protected:
            index = protected.end()
            continue

        char: str = source[index]

        if char == "{":
            depth += 1
        elif char == "}":
            depth -= 1

            if depth == 0:
                return index

        index += 1

    raise ValueError("Unclosed constant table")


def _split_fields(source: str) -> list[str]:
    """Splits table fields while preserving nested expressions."""
    fields: list[str] = []
    depth: int = 0
    start: int = 0
    index: int = 0

    while index < len(source):
        protected: re.Match[str] = PROTECTED_PATTERN.match(source, index)
        if protected:
            index = protected.end()
            continue

        char: str = source[index]

        if char in "{([":
            depth += 1
        elif char in "})]":
            depth -= 1
        elif char in ",;" and depth == 0:
            fields.append(source[start:index].strip())
            start = index + 1

        index += 1

    remaining: str = source[start:].strip()

    if remaining:
        fields.append(remaining)

    return fields


def _flatten_table(source: str, prefix: str) -> dict[str, str]:
    """Recursively flattens named table fields."""
    constants: dict[str, str] = {}

    for field in _split_fields(source):
        if not field:
            continue

        match: re.Match[str] = re.fullmatch(
            pattern=r"(\w+)\s*=\s*(.+)",
            string=field,
            flags=re.DOTALL,
        )
        if not match:
            raise ValueError(f"Invalid constant field: {field}")

        name: str = f"{prefix}.{match.group(1)}"
        value: str = match.group(2).strip()

        if value.startswith("{"):
            constants.update(_flatten_table(source=value[1:-1], prefix=name))
        else:
            constants[name] = value

    return constants


def _replace_references(source: str, constants: dict[str, str]) -> str:
    """Replaces constant references outside strings and comments."""
    if not constants:
        return source

    references: str = "|".join(
        re.escape(name)
        for name in sorted(
            constants,
            key=len,
            reverse=True,
        )
    )

    pattern: re.Pattern[str] = re.compile(
        pattern=(
            PROTECTED_PATTERN.pattern + rf"|(?P<reference>(?<![\w.:])(?:{references})(?![\w.]))"
        ),
        flags=re.DOTALL,
    )

    def _replace(match: re.Match[str]) -> str:
        reference: str | None = match.group("reference")
        if reference is None:
            return match.group()

        return constants[reference]

    return pattern.sub(_replace, source)


def flatten_constants(source: str) -> str:
    """Flattens constant tables and rewrites subsequent references."""
    constants: dict[str, str] = {}
    result: list[str] = []
    position: int = 0

    while match := CONST_PATTERN.search(source, position):
        result.append(_replace_references(
            source=source[position:match.start()],
            constants=constants,
        ))

        name: str = match.group(1)
        start: int = match.end() - 1
        end: int = _find_table_end(source, start)

        fields: dict[str, str] = _flatten_table(
            source=_strip_table_comments(source[start + 1:end]),
            prefix=name,
        )

        declarations: list[str] = []

        for path, value in fields.items():
            flat_name: str = path.replace(".", "_")
            value: str = _replace_references(value, constants)
            declarations.append(f"--[[$const]]\nlocal {flat_name} = {value}")

        constants.update({path: path.replace(".", "_") for path in fields})

        result.append("\n".join(declarations))
        position = end + 1

    result.append(_replace_references(source=source[position:], constants=constants))

    return "".join(result)
