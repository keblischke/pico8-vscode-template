--- Shared PICO-8 constants.

--- Screen dimensions in pixels.
---@class ScreenDimensions
---@field WIDTH integer Screen width in pixels.
---@field HEIGHT integer Screen height in pixels.
---@export
local SCREEN = {
    WIDTH = 128,
    HEIGHT = 128,
}

--- Button mappings.
---@class ButtonMappings
---@field LEFT integer Left button.
---@field RIGHT integer Right button.
---@field UP integer Up button.
---@field DOWN integer Down button.
---@field O integer O button.
---@field X integer X button.
---@export
local BUTTON = {
    LEFT = 0,
    RIGHT = 1,
    UP = 2,
    DOWN = 3,
    O = 4,
    X = 5,
}

--- Player mappings.
---@class PlayerMappings
---@field ONE integer First player.
---@field TWO integer Second player.
---@field THREE integer Third player.
---@field FOUR integer Fourth player.
---@field FIVE integer Fifth player.
---@field SIX integer Sixth player.
---@field SEVEN integer Seventh player.
---@field EIGHT integer Eighth player.
---@export
local PLAYER = {
    ONE = 0,
    TWO = 1,
    THREE = 2,
    FOUR = 3,
    FIVE = 4,
    SIX = 5,
    SEVEN = 6,
    EIGHT = 7,
}

--- Color mappings.
---@class ColorMappings
---@field BLACK integer Black color.
---@field DARK_BLUE integer Dark blue color.
---@field DARK_PURPLE integer Dark purple color.
---@field DARK_GREEN integer Dark green color.
---@field BROWN integer Brown color.
---@field DARK_GRAY integer Dark gray color.
---@field LIGHT_GRAY integer Light gray color.
---@field WHITE integer White color.
---@field RED integer Red color.
---@field ORANGE integer Orange color.
---@field YELLOW integer Yellow color.
---@field GREEN integer Green color.
---@field BLUE integer Blue color.
---@field INDIGO integer Indigo color.
---@field PINK integer Pink color.
---@field PEACH integer Peach color.
---@export
local COLOR = {
    BLACK = 0,
    DARK_BLUE = 1,
    DARK_PURPLE = 2,
    DARK_GREEN = 3,
    BROWN = 4,
    DARK_GRAY = 5,
    LIGHT_GRAY = 6,
    WHITE = 7,
    RED = 8,
    ORANGE = 9,
    YELLOW = 10,
    GREEN = 11,
    BLUE = 12,
    INDIGO = 13,
    PINK = 14,
    PEACH = 15,
}

--- Sprite sizes.
---@class SpriteSizes
---@field SMALL integer 8x8 sprite size.
---@field MEDIUM integer 16x16 sprite size.
---@field LARGE integer 32x32 sprite size.
---@field HUGE integer 64x64 sprite size.
---@export
local SPRITE_SIZE = {
    SMALL = 8,
    MEDIUM = 16,
    LARGE = 32,
    HUGE = 64,
}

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

--- Sprite mappings.
---@class SpriteMappings
---@field STAR integer Star sprite.
---@export
local SPRITE = {
    STAR = 0,
}

--- Sound mappings.
---@class SoundMappings
---@field BLIP integer Blip sound.
---@export
local SOUND = {
    BLIP = 0,
}
