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
