--- Text settings.
---@class TextConfig
---@field CONTENT string Text to display.
---@field X integer Initial X position.
---@field Y integer Initial Y position.
---@field COLOR integer Text color.
---@field IS_WIDE boolean Whether to use wide text.
---@field IS_TALL boolean Whether to use tall text.

--- Text entries.
---@type table<TextConfig>
---@export
---@const
local TEXT_CONFIG = {

    {
        CONTENT = "Hello, PICO-8!",
        X = SCREEN.WIDTH / 2,
        Y = 16,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = true,
        IS_TALL = true,
    },

    {
        CONTENT = "Use the D-pad to move",
        X = SCREEN.WIDTH / 2,
        Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL / 2 - 20,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = false,
        IS_TALL = false,
    },

    {
        CONTENT = "Press O to play a sound",
        X = SCREEN.WIDTH / 2,
        Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL / 2 - 10,
        COLOR = COLOR.DARK_PURPLE,
        IS_WIDE = false,
        IS_TALL = false,
    },

}
