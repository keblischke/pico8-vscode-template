--- Font widths.
---@class FontWidths
---@field NORMAL integer 4 pixel character width.
---@field WIDE integer 8 pixel character width.

--- Font Heights.
---@class FontHeights
---@field NORMAL integer 6 pixel character height.
---@field TALL integer 12 pixel character height.

--- Font sizes.
---@class FontSizes
---@field WIDTH FontWidths Font widths.
---@field HEIGHT FontHeights Font heights.
---@export
---@const
local FONT_SIZES = {
    WIDTH = {
        NORMAL = 4,
        WIDE = 8,
    },
    HEIGHT = {
        NORMAL = 6,
        TALL = 12,
    },
}
