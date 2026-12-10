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
        WELCOME_TEXT_CONFIG.CONTENT,
        WELCOME_TEXT_CONFIG.X,
        WELCOME_TEXT_CONFIG.Y,
        WELCOME_TEXT_CONFIG.COLOR,
        WELCOME_TEXT_CONFIG.IS_WIDE,
        WELCOME_TEXT_CONFIG.IS_TALL
    )

    tutorial = Text.init(
        TUTORIAL_TEXT_CONFIG.CONTENT,
        TUTORIAL_TEXT_CONFIG.X,
        TUTORIAL_TEXT_CONFIG.Y,
        TUTORIAL_TEXT_CONFIG.COLOR,
        TUTORIAL_TEXT_CONFIG.IS_WIDE,
        TUTORIAL_TEXT_CONFIG.IS_TALL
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

    welcome:draw()
    tutorial:draw()

    player:draw()
end
