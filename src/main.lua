--- Game entry point.

#include ../src/values/constants.lua
#include ../src/values/config.lua
#include ../src/values/settings.lua
#include ../src/values/globals.lua

#include ../src/entities/player.lua
#include ../src/entities/text.lua

function _init()
    player = Player.init(
        PLAYER_CONFIG.START_X,
        PLAYER_CONFIG.START_Y,
        PLAYER_CONFIG.SPRITE,
        PLAYER_CONFIG.SIZE,
        PLAYER_CONFIG.SPEED
    )

    welcome = Text.init(
        TEXT_CONFIG.WELCOME.CONTENT,
        TEXT_CONFIG.WELCOME.X,
        TEXT_CONFIG.WELCOME.Y,
        TEXT_CONFIG.WELCOME.COLOR,
        TEXT_CONFIG.WELCOME.IS_WIDE,
        TEXT_CONFIG.WELCOME.IS_TALL
    )

    tutorial = Text.init(
        TEXT_CONFIG.TUTORIAL.CONTENT,
        TEXT_CONFIG.TUTORIAL.X,
        TEXT_CONFIG.TUTORIAL.Y,
        TEXT_CONFIG.TUTORIAL.COLOR,
        TEXT_CONFIG.TUTORIAL.IS_WIDE,
        TEXT_CONFIG.TUTORIAL.IS_TALL
    )
end

function _update()
    player:update(
        btn(BUTTON.LEFT),
        btn(BUTTON.RIGHT),
        btn(BUTTON.UP),
        btn(BUTTON.DOWN)
    )
end

function _draw()
    cls(GAME_CONFIG.BACKGROUND)

    welcome:draw()
    tutorial:draw()

    player:draw()
end
