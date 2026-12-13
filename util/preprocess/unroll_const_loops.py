"""Unrolls PICO-8 all() loops over compile-time tables."""

from collections.abc import Iterator
import re

from pico_parse import Node, NodeType, VarBase, parse # type: ignore
from pico_srcdefs import Source # type: ignore
from pico_tokenize import VarKind, tokenize # type: ignore

from .flatten_constants import CONST_PATTERN, ConstantPath


BREAK_BOUNDARIES = (
    NodeType.for_, NodeType.for_in, NodeType.while_, NodeType.repeat, NodeType.function,
)


def _integer(node: Node) -> int | None:
    text = node.source_text
    return int(text) if re.fullmatch(r"-?[0-9]+", text) else None


def _collect_values(
    node: Node, path: ConstantPath, values: dict[ConstantPath, Node],
) -> None:
    values[path] = node
    if node.type != NodeType.table:
        return

    fields: dict[str | int, Node] = {}
    index = 1
    for field in node.items:
        if field.type == NodeType.table_member:
            fields[field.key.name] = field.value
        elif field.type == NodeType.table_index:
            key = _integer(field.key)
            if key is not None:
                fields[key] = field.value
        else:
            fields[index] = field
            index += 1

    for key, value in fields.items():
        _collect_values(value, (*path, key), values)


def _reference(node: Node, bindings: dict[VarBase, ConstantPath]) -> ConstantPath | None:
    if node.type == NodeType.var:
        return bindings.get(node.var)
    if node.type == NodeType.group:
        return _reference(node.child, bindings)
    if node.type in (NodeType.member, NodeType.index):
        prefix = _reference(node.child, bindings)
        key = node.key.name if node.type == NodeType.member else _integer(node.key)
        if prefix is not None and key is not None:
            return (*prefix, key)
    return None


def _format_reference(path: ConstantPath) -> str:
    return "".join(f"[{key}]" if isinstance(key, int) else f".{key}" for key in path)[1:]


def _breaks_loop(node: Node) -> bool:
    if node.type == NodeType.break_:
        return True
    if node.type in BREAK_BOUNDARIES:
        return False
    return any(_breaks_loop(child) for child in node.children if child.is_node)


def unroll_const_loops(source: str) -> str:
    """Expands each iteration into a scoped block before constants are flattened."""
    annotated = {match.end() - 1 for match in CONST_PATTERN.finditer(source)}
    if not annotated:
        return source

    lua = Source("resolved PICO-8 source", source)
    tokens, errors = tokenize(lua)
    if errors:
        raise ValueError(str(errors[0]))
    root, errors = parse(lua, tokens)
    if errors:
        raise ValueError(str(errors[0]))

    constants: dict[VarBase, ConstantPath] = {}
    values: dict[ConstantPath, Node] = {}

    def collect(node: Node) -> None:
        if node.type == NodeType.local and len(node.targets) == len(node.sources) == 1:
            table = node.sources[0]
            if table.type == NodeType.table and table.idx in annotated:
                target = node.targets[0]
                path = (target.name,)
                constants[target.var] = path
                _collect_values(table, path, values)

    root.traverse_nodes(pre=collect)

    def render(
        node: Node, start: int, end: int, aliases: dict[VarBase, ConstantPath],
    ) -> str:
        parts: list[str] = []
        for first, last, replacement in edits(node, aliases):
            parts.extend((source[start:first], replacement))
            start = last
        parts.append(source[start:end])
        return "".join(parts)

    def unroll(node: Node, path: ConstantPath, aliases: dict[VarBase, ConstantPath]) -> str:
        target, *extra = node.targets
        extra_names = ", ".join(item.name for item in extra)
        body_start = node.body.prev_token().endidx
        body_end = node.children[-1].idx
        # PICO-8 shorthand if and while statements use line breaks as delimiters.
        separator = "\n" if "\n" in node.source_text else " "
        blocks: list[str] = []

        indices = sorted(
            key for *prefix, key in values
            if tuple(prefix) == path and isinstance(key, int) and key > 0
        )
        for index in indices:
            item_path = (*path, index)
            value = values[item_path]
            if value.type == NodeType.const and value.token.value == "nil":
                continue

            declaration = f"local {extra_names};" if extra_names else ""
            item_aliases = aliases
            opening = "do"
            if value.type == NodeType.table:
                item_aliases = {**aliases, target.var: item_path}
            else:
                names = f"{target.name}, {extra_names}" if extra_names else target.name
                reference = _format_reference(item_path)
                declaration = f"local {names} = {reference};"
                if value.type != NodeType.const:
                    opening = f"if {reference} != nil then"

            body = render(node.body, body_start, body_end, item_aliases)
            blocks.append(separator.join((opening, declaration, body, "end")))

        if not blocks:
            return "do end"
        result = separator.join(blocks)
        if _breaks_loop(node.body):
            return separator.join(("repeat", result, "until true"))
        if len(blocks) > 1 and separator == "\n":
            return separator.join(("do", result, "end"))
        return result

    def edits(
        node: Node, aliases: dict[VarBase, ConstantPath],
    ) -> Iterator[tuple[int, int, str]]:
        if node.type == NodeType.for_in and len(node.sources) == 1:
            call = node.sources[0]
            if call.type == NodeType.call and len(call.args) == 1:
                func = call.func
                if func.type == NodeType.var and func.kind == VarKind.global_ and func.name == "all":
                    path = _reference(call.args[0], constants | aliases)
                    if path in values and values[path].type == NodeType.table:
                        yield node.idx, node.endidx, unroll(node, path, aliases)
                        return

        if aliases and node.type != NodeType.group:
            path = _reference(node, aliases)
            if path is not None:
                value = values.get(path)
                if node.assignment or value is None or value.type == NodeType.table:
                    raise ValueError(f"Expected a scalar constant field at {node.source_text!r}")
                yield node.idx, node.endidx, _format_reference(path)
                return

        for child in node.children:
            if child.is_node:
                yield from edits(child, aliases)

    return render(root, 0, len(source), {})
