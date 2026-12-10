--- Pre-configured game parameters.

--- Game configuration values.
---@class GAME_CONFIG
---@field BACKGROUND integer Game background color.
---@export
local GAME_CONFIG = {
    BACKGROUND = COLOR.PINK,
}

--- Player configuration values.
---@class PLAYER_CONFIG
---@field START_X integer Player starting X position.
---@field START_Y integer Player starting Y position.
---@field SPRITE integer Player sprite.
---@field SIZE integer Player sprite size.
---@field SPEED integer Movement speed.
---@export
local PLAYER_CONFIG = {
    START_X = SCREEN.WIDTH / 2,
    START_Y = SCREEN.HEIGHT / 2,
    SPRITE = SPRITE.STAR,
    SIZE = SPRITE_SIZE.SMALL,
    SPEED = 2,
}

--- Welcome text configuration values.
---@class WELCOME_TEXT_CONFIG
---@field CONTENT string Welcome text content.
---@field X integer Welcome text starting X position.
---@field Y integer Welcome text starting Y position.
---@field COLOR integer Welcome text color.
---@field IS_WIDE boolean Whether welcome text is wide.
---@field IS_TALL boolean Whether welcome text is tall.
---@export
local WELCOME_TEXT_CONFIG = {
    CONTENT = "Hello, PICO-8!",
    X = SCREEN.WIDTH / 2,
    Y = 16,
    COLOR = COLOR.DARK_PURPLE,
    IS_WIDE = true,
    IS_TALL = true,
}

--- Tutorial text configuration values.
---@class TUTORIAL_TEXT_CONFIG
---@field CONTENT string Tutorial text content.
---@field X integer Tutorial text starting X position.
---@field Y integer Tutorial text starting Y position.
---@field COLOR integer Tutorial text color.
---@field IS_WIDE boolean Whether tutorial text is wide.
---@field IS_TALL boolean Whether tutorial text is tall.
---@export
local TUTORIAL_TEXT_CONFIG = {
    CONTENT = "Press arrow keys to move",
    X = SCREEN.WIDTH / 2,
    Y = SCREEN.HEIGHT - 13,
    COLOR = COLOR.DARK_PURPLE,
    IS_WIDE = false,
    IS_TALL = false,
}
