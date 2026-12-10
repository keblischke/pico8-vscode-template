--- Pre-configured game parameters.

--- Game configuration values.
---@class GAME_CONFIG
---@field BACKGROUND integer Game background color.
---@export
local GAME_CONFIG = {
    BACKGROUND = COLORS.DARK_GRAY,
}

--- Player configuration values.
---@class PLAYER_CONFIG
---@field SPRITE integer Player sprite.
---@field SIZE integer Player sprite size.
---@field SPEED integer Movement speed.
---@export
local PLAYER_CONFIG = {
    SPRITE = SPRITES.STAR,
    SIZE = SPRITE_SIZES.SMALL,
    SPEED = 2,
}

--- Welcome text configuration values.
---@class WELCOME_TEXT_CONFIG
---@field CONTENT string Welcome text content.
---@field COLOR integer Welcome text color.
---@field IS_WIDE boolean Whether welcome text is wide.
---@field IS_TALL boolean Whether welcome text is tall.
---@export
local WELCOME_TEXT_CONFIG = {
    CONTENT = "Hello, PICO-8!",
    COLOR = COLORS.WHITE,
    IS_WIDE = true,
    IS_TALL = true,
}

--- Tutorial text configuration values.
---@class TUTORIAL_TEXT_CONFIG
---@field CONTENT string Tutorial text content.
---@field COLOR integer Tutorial text color.
---@field IS_WIDE boolean Whether tutorial text is wide.
---@field IS_TALL boolean Whether tutorial text is tall.
---@export
local TUTORIAL_TEXT_CONFIG = {
    CONTENT = "Press arrow keys to move",
    COLOR = COLORS.WHITE,
    IS_WIDE = false,
    IS_TALL = false,
}
