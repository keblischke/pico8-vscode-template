--- Game entry point.

#include ../src/values/constants.lua
#include ../src/values/config.lua
#include ../src/values/settings.lua
#include ../src/values/globals.lua

#include ../src/entities/player.lua

function _init()
    player = Player.init(
        SCREEN.WIDTH / 2,
        SCREEN.HEIGHT / 2,
        PLAYER_CONFIG.RADIUS,
        PLAYER_CONFIG.COLOR,
        PLAYER_CONFIG.SPEED
    )
end

function _update()
    player:update(
        btn(BUTTONS.LEFT),
        btn(BUTTONS.RIGHT),
        btn(BUTTONS.UP),
        btn(BUTTONS.DOWN)
    )
end

function _draw()
    cls(GAME_CONFIG.BACKGROUND)

    player:draw()
end
