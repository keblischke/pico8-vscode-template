--- Game entry point.

#include ../src/values/constants.lua
#include ../src/values/config.lua
#include ../src/values/settings.lua
#include ../src/values/globals.lua

#include ../src/entities/entity.lua

function _init()
    player = Entity.init(
        SCREEN.WIDTH / 2,
        SCREEN.HEIGHT / 2,
        10,
        COLORS.WHITE,
        2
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
    cls(COLORS.BLACK)

    player:draw()
end
