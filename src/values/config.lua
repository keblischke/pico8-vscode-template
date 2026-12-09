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
---@field RADIUS integer Player radius in pixels.
---@field COLOR integer Player color.
---@field SPEED integer Movement speed.
---@export
local PLAYER_CONFIG = {
    RADIUS = 10,
    COLOR = COLORS.WHITE,
    SPEED = 2,
}
