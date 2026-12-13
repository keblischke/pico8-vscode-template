--- Player configuration values.
---@class PlayerConfig
---@field Mapping PlayerMappings Internal player mapping.
---@field START_X integer Player starting X position.
---@field START_Y integer Player starting Y position.
---@field SPRITE SpriteMappings Player sprite.
---@field SPRITE_SIZE SpriteSizes Player sprite size.
---@field SPEED integer Player movement speed.

--- Player configuration values set.
---@type table<PlayerConfig>
---@export
---@const
local PLAYER_CONFIG = {

    --- Player one configuration values.
    ---@class PlayerConfig
    {
        MAPPING = PLAYER.ONE,
        START_X = SCREEN.WIDTH / 2,
        START_Y = SCREEN.HEIGHT / 2,
        SPRITE = SPRITE.STAR,
        SIZE = SPRITE_SIZE.SMALL,
        SPEED = 2,
    },

}
