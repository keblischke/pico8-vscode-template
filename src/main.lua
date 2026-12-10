--- Game entry point.

#include ./values/constants/screen.lua
#include ./values/constants/buttons.lua
#include ./values/constants/players.lua
#include ./values/constants/colors.lua
#include ./values/constants/sprites.lua
#include ./values/constants/fonts.lua
#include ./values/constants/sounds.lua

#include ./values/config/game.lua
#include ./values/config/player.lua
#include ./values/config/texts.lua

#include ./values/settings.lua

#include ./values/globals/controller.lua

#include ./entities/player.lua
#include ./entities/text.lua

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
