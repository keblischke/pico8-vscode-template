--- Player configuration values.
---@class PlayerConfig
---@field START_X integer Player starting X position.
---@field START_Y integer Player starting Y position.
---@field SPRITE integer Player sprite.
---@field SIZE integer Player sprite size.
---@field SPEED integer Movement speed.
---@export
---@const
local PLAYER_CONFIG = {
    START_X = SCREEN.WIDTH / 2,
    START_Y = SCREEN.HEIGHT / 2,
    SPRITE = SPRITE.STAR,
    SIZE = SPRITE_SIZE.SMALL,
    SPEED = 2,
}
