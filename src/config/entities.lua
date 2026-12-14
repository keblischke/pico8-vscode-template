--- Entity configurations.
---@export
local ENTITY_CONFIG = {

    --- Player settings.
    {
        TRANSFORM = {
            X = SCREEN.WIDTH / 2,
            Y = SCREEN.HEIGHT / 2,
        },
        MOVEMENT = {
            SPEED = 2,
        },
        INPUT = {
            PLAYER = PLAYER.ONE,
        },
        SPRITE = {
            IMAGE = SPRITE.STAR,
            SIZE = SPRITE_SIZE.SMALL,
        },
        TEXT = nil,
    },

    --- Welcome text settings.
    {
        TRANSFORM = {
            X = SCREEN.WIDTH / 2,
            Y = FONT_SIZES.HEIGHT.TALL,
        },
        MOVEMENT = nil,
        INPUT = nil,
        SPRITE = nil,
        TEXT = {
            CONTENT = "Hello, PICO-8!",
            COLOR = COLOR.DARK_GRAY,
            IS_WIDE = true,
            IS_TALL = true,
        },
    },

    --- Movement tutorial text settings.
    {
        TRANSFORM = {
            X = SCREEN.WIDTH / 2,
            Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL,
        },
        MOVEMENT = nil,
        INPUT = nil,
        SPRITE = nil,
        TEXT = {
            CONTENT = "Use d-pad to move",
            COLOR = COLOR.DARK_GRAY,
            IS_WIDE = false,
            IS_TALL = false,
        },
    },

    --- Sound tutorial text settings.
    {
        TRANSFORM = {
            X = SCREEN.WIDTH / 2,
            Y = SCREEN.HEIGHT - FONT_SIZES.HEIGHT.NORMAL * 2,
        },
        MOVEMENT = nil,
        INPUT = nil,
        SPRITE = nil,
        TEXT = {
            CONTENT = "Press O to play sound",
            COLOR = COLOR.DARK_GRAY,
            IS_WIDE = false,
            IS_TALL = false,
        },
    },

}
