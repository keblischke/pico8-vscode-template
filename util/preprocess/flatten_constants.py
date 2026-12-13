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

IDENTIFIER: str = r"[^\W\d]\w*"
NUMERIC_KEY: str = r"\[\s*(-?[0-9]+)\s*\]"
FIELD_PATTERN: re.Pattern[str] = re.compile(
    rf"(?:({IDENTIFIER})|{NUMERIC_KEY})\s*=(?!=)\s*(.+)",
    re.DOTALL,
)
PATH_COMPONENT_PATTERN: re.Pattern[str] = re.compile(rf"({IDENTIFIER})|{NUMERIC_KEY}")
REFERENCE_PATTERN: re.Pattern[str] = re.compile(
    PROTECTED_PATTERN.pattern
    + rf"|(?P<reference>(?<![\w.:]){IDENTIFIER}"
    + rf"(?:\s*(?:\.\s*{IDENTIFIER}|{NUMERIC_KEY}))+)",
    re.DOTALL,
)

ConstantPath = tuple[str | int, ...]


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


def _flatten_table(source: str, prefix: ConstantPath) -> dict[ConstantPath, str]:
    """Recursively flattens named, indexed, and positional table fields."""
    fields: dict[str | int, str] = {}
    next_index: int = 1

    for field in _split_fields(source):
        if not field:
            continue

        match = FIELD_PATTERN.fullmatch(field)
        if match:
            name, index, value = match.groups()
            key = int(index) if index is not None else name
            fields[key] = value.strip()
        elif field.startswith("--") or (
            field.startswith("[") and not PROTECTED_PATTERN.match(field)
        ):
            raise ValueError(f"Invalid constant field: {field}")
        else:
            fields[next_index] = field
            next_index += 1

    constants: dict[ConstantPath, str] = {}
    for key, value in fields.items():
        path: ConstantPath = (*prefix, key)
        if value.startswith("{"):
            constants.update(_flatten_table(source=value[1:-1], prefix=path))
        else:
            constants[path] = value

    return constants


def _replace_references(source: str, constants: dict[ConstantPath, str]) -> str:
    """Replaces constant references outside strings and comments."""
    if not constants:
        return source

    def _replace(match: re.Match[str]) -> str:
        reference: str | None = match.group("reference")
        if reference is None:
            return match.group()

        path: ConstantPath = tuple(
            name if name else int(index)
            for name, index in PATH_COMPONENT_PATTERN.findall(reference)
        )
        return constants.get(path, reference)

    return REFERENCE_PATTERN.sub(_replace, source)


def flatten_constants(source: str) -> str:
    """Flattens constant tables and rewrites subsequent references."""
    constants: dict[ConstantPath, str] = {}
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

        fields: dict[ConstantPath, str] = _flatten_table(
            source=_strip_table_comments(source[start + 1:end]),
            prefix=(name,),
        )

        declarations: list[str] = []
        flat_names: dict[ConstantPath, str] = {}

        for path, value in fields.items():
            flat_name: str = "_".join(str(key).replace("-", "neg") for key in path)
            flat_names[path] = flat_name
            value: str = _replace_references(value, constants)
            declarations.append(f"--[[$const]]\nlocal {flat_name} = {value}")

        constants.update(flat_names)

        result.append("\n".join(declarations))
        position = end + 1

    result.append(_replace_references(source=source[position:], constants=constants))

    return "".join(result)
