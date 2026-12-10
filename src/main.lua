--- Game entry point.

#include ./src/values/constants/screen.lua
#include ./src/values/constants/buttons.lua
#include ./src/values/constants/players.lua
#include ./src/values/constants/colors.lua
#include ./src/values/constants/sprites.lua
#include ./src/values/constants/fonts.lua
#include ./src/values/constants/sounds.lua

#include ./src/values/config/game.lua
#include ./src/values/config/player.lua
#include ./src/values/config/texts.lua

#include ./src/values/settings.lua

#include ./src/values/globals/controller.lua

#include ./src/entities/player.lua
#include ./src/entities/text.lua

function _init()
    controller = Controller.init(PLAYER.ONE)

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

    moveTutorial = Text.init(
        TEXT_CONFIG.MOVE_TUTORIAL.CONTENT,
        TEXT_CONFIG.MOVE_TUTORIAL.X,
        TEXT_CONFIG.MOVE_TUTORIAL.Y,
        TEXT_CONFIG.MOVE_TUTORIAL.COLOR,
        TEXT_CONFIG.MOVE_TUTORIAL.IS_WIDE,
        TEXT_CONFIG.MOVE_TUTORIAL.IS_TALL
    )

    soundTutorial = Text.init(
        TEXT_CONFIG.SOUND_TUTORIAL.CONTENT,
        TEXT_CONFIG.SOUND_TUTORIAL.X,
        TEXT_CONFIG.SOUND_TUTORIAL.Y,
        TEXT_CONFIG.SOUND_TUTORIAL.COLOR,
        TEXT_CONFIG.SOUND_TUTORIAL.IS_WIDE,
        TEXT_CONFIG.SOUND_TUTORIAL.IS_TALL
    )
end

function _update()
    controller:update()

    player:update(
        controller.leftIsPressed,
        controller.rightIsPressed,
        controller.upIsPressed,
        controller.downIsPressed
    )

    if controller.oJustPressed then
        sfx(SOUND.BLIP)
    end
end

function _draw()
    cls(GAME_CONFIG.BACKGROUND)

    welcome:draw()
    moveTutorial:draw()
    soundTutorial:draw()

    player:draw()
end
