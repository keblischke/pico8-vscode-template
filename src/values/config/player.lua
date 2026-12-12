--- Player configuration values.
---@class PlayerConfig
---@field SPEED integer Movement speed.
---@export
---@const
local PLAYER_CONFIG = {

    --- Player starting X position.
    ---@type integer
    START_X = SCREEN.WIDTH / 2,

    --- Player starting Y position.
    ---@type integer
    START_Y = SCREEN.HEIGHT / 2,

    --- Player sprite.
    ---@type SpriteMappings
    SPRITE = SPRITE.STAR,

    --- Player sprite size.
    ---@type SpriteSizes
    SIZE = SPRITE_SIZE.SMALL,

    --- Movement speed.
    ---@type integer
    SPEED = 2,

}
