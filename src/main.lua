--- Game entry point.

#include ./constants/screen.lua
#include ./constants/buttons.lua
#include ./constants/players.lua
#include ./constants/colors.lua
#include ./constants/sprites.lua
#include ./constants/fonts.lua
#include ./constants/sounds.lua
#include ./constants/components.lua

#include ./config/game.lua
#include ./config/players.lua
#include ./config/texts.lua

#include ./types/component.lua
#include ./types/components.lua
#include ./types/updatable.lua
#include ./types/drawable.lua

#include ./containers/entity.lua
#include ./components/transform.lua
#include ./components/movement.lua

#include ./entities/player.lua
#include ./entities/text.lua

#include ./managers/input.lua
#include ./managers/entities.lua

function _init()
    input = InputManager.init()
    entities = EntityManager.init()
end

function _update()
    input:update()
    entities:update()
end

function _draw()
    cls(GAME_CONFIG.BACKGROUND)

    entities:draw()
end
