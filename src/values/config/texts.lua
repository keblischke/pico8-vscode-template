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
---@export
---@const
local TEXT_CONFIG = {

    --- Welcome text configuration values.
    ---@class TextConfig
    WELCOME = {
        CONTENT = "Hello, PICO-8!",
        X = SCREEN.WIDTH / 2,
        Y = 16,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = true,
        IS_TALL = true,
    },

    --- Movement tutorial text configuration values.
    ---@class TextConfig
    MOVE_TUTORIAL = {
        CONTENT = "Press d-pad to move",
        X = SCREEN.WIDTH / 2,
        Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL / 2 - 20,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = false,
        IS_TALL = false,
    },

    --- Sound tutorial text configuration values.
    ---@class TextConfig
    SOUND_TUTORIAL = {
        CONTENT = "Press O to play sound",
        X = SCREEN.WIDTH / 2,
        Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL / 2 - 10,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = false,
        IS_TALL = false,
    },

}
