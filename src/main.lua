--- Game entry point.

#include ./constants/screen.lua
#include ./constants/buttons.lua
#include ./constants/players.lua
#include ./constants/colors.lua
#include ./constants/sprites.lua
#include ./constants/fonts.lua
#include ./constants/sounds.lua

#include ./config/game.lua
#include ./config/player.lua
#include ./config/texts.lua

#include ./globals/controller.lua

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
