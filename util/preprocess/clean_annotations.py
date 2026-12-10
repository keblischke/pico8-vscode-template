import re


LUA_PATTERN: re.Pattern[str] = re.compile(
    pattern=r'--\[(?P<comment_eq>=*)\[.*?\](?P=comment_eq)\]'
            r'|--[^\r\n]*'
            r'|"(?:\\.|[^"\\])*"'
            r"|'(?:\\.|[^'\\])*'"
            r'|\[(?P<string_eq>=*)\[.*?\](?P=string_eq)\]',
    flags=re.DOTALL,
)


def remove_annotations(source: str) -> str:
    """Removes LuaLS annotations from Lua source code."""

    def _replace(match: re.Match[str]) -> str:
        value: str = match.group(0)

        if value.startswith("---@"):
            return ""

        return value

    return LUA_PATTERN.sub(_replace, source)
