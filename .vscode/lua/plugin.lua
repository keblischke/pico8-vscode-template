--- PICO-8 LuaLS plugin.
---
--- Extends LuaLS with support for PICO-8 include directives
--- and cross-file resolution of explicitly exported symbols.
---
--- All transformations affect static analysis only.
--- Original source files remain unchanged.
---@class TextDiff
---@field start integer Start byte position (inclusive).
---@field finish integer End byte position (inclusive).
---@field text string Replacement text.

---@diagnostic disable: undefined-field, undefined-global

log.info("[PICO8] Plugin loaded")

--- Determines whether a document should be processed.
---@param uri string Document URI.
---@return boolean supported Whether the document is supported.
local function is_supported_document(uri)
    return (
        uri:match("%.lua$") ~= nil
        and uri:find("/src/", 1, true) ~= nil
    ) or uri:match("%.p8$") ~= nil
end

--- Resolves explicitly exported local declarations.
---
--- Replaces the `local` keyword with whitespace to expose
--- the declaration as a global symbol during static analysis.
---@param text string Original document content.
---@return TextDiff[] diffs List of export transformations.
local function resolve_exports(text)
    local diffs = {}
    local export_pattern = "%-%-%-@export[ \t]*\r?\n"
    local comment_pattern = "^[ \t]*%-%-%-[^\r\n]*\r?\n"
    local local_pattern = "^[ \t]*()local()[ \t]+"
    local search_position = 1

    while true do
        local export_start, export_finish = text:find(
            export_pattern,
            search_position
        )

        if not export_start then
            break
        end

        local position = export_finish + 1

        while true do
            local _, comment_finish = text:sub(position):find(comment_pattern)

            if not comment_finish then
                break
            end

            position = position + comment_finish
        end

        local _, _, local_start, local_finish = text:sub(position):find(
            local_pattern
        )

        if local_start then
            local_start = position + local_start - 1
            local_finish = position + local_finish - 1

            diffs[#diffs + 1] = {
                start = local_start,
                finish = local_finish - 1,
                text = "     "
            }
        end

        search_position = export_finish + 1
    end

    return diffs
end

--- Resolves PICO-8 include directives.
---
--- Replaces the `#include` keyword with a Lua comment prefix
--- and whitespace while preserving source positions.
---@param text string Original document content.
---@return TextDiff[] diffs List of include transformations.
local function resolve_includes(text)
    local diffs = {}

    for start, finish in text:gmatch(
        "()#include()[ \t]+"
    ) do
        diffs[#diffs + 1] = {
            start = start,
            finish = finish - 1,
            text = "--      "
        }
    end

    return diffs
end

--- Collects and sorts all source transformations.
---@param text string Original document content.
---@return TextDiff[] diffs Sorted list of transformations.
local function resolve_transformations(text)
    local diffs = {}

    for _, diff in ipairs(resolve_exports(text)) do
        diffs[#diffs + 1] = diff
    end

    for _, diff in ipairs(resolve_includes(text)) do
        diffs[#diffs + 1] = diff
    end

    table.sort(diffs, function(a, b)
        return a.start < b.start
    end)

    return diffs
end

--- LuaLS document transformation callback.
---
--- Called whenever LuaLS loads or updates a document.
--- Applies PICO-8-specific source transformations without
--- modifying the original document.
---@param uri string Document URI.
---@param text string Original document content.
---@return TextDiff[]? diffs Transformations, or nil if unchanged.
function OnSetText(uri, text)
    if not is_supported_document(uri) then
        return nil
    end

    local diffs = resolve_transformations(text)

    log.info(
        "[PICO8] " .. uri
        .. " | Transformations: " .. #diffs
    )

    if #diffs == 0 then
        return nil
    end

    return diffs
end
