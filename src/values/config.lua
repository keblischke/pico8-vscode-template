--- Pre-configured game parameters.

--- Game configuration values.
---@class GameConfig
---@field BACKGROUND integer Game background color.
---@export
local GAME_CONFIG = {
    BACKGROUND = COLOR.PINK,
}

--- Player configuration values.
---@class PlayerConfig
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

--- Text configuration values.
---@class TextConfig
---@field CONTENT string Welcome text content.
---@field X integer Welcome text starting X position.
---@field Y integer Welcome text starting Y position.
---@field COLOR integer Welcome text color.
---@field IS_WIDE boolean Whether welcome text is wide.
---@field IS_TALL boolean Whether welcome text is tall.

--- Text configuration values set.
---@class TextConfigSet
---@field WELCOME TextConfig Welcome text configuration values.
---@field TUTORIAL TextConfig Tutorial text configuration values.
---@export
local TEXT_CONFIG = {
    WELCOME = {
        CONTENT = "Hello, PICO-8!",
        X = SCREEN.WIDTH / 2,
        Y = 16,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = true,
        IS_TALL = true,
    },
    MOVE_TUTORIAL = {
        CONTENT = "Press d-pad to move",
        X = SCREEN.WIDTH / 2,
        Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL / 2 - 20,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = false,
        IS_TALL = false,
    },
    SOUND_TUTORIAL = {
        CONTENT = "Press O to play sound",
        X = SCREEN.WIDTH / 2,
        Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL / 2 - 10,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = false,
        IS_TALL = false,
    },
}
