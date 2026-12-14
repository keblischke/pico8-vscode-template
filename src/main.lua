--- Game entry point.

#include ./constants/screen.lua
#include ./constants/buttons.lua
#include ./constants/players.lua
#include ./constants/colors.lua
#include ./constants/sprites.lua
#include ./constants/fonts.lua
#include ./constants/sounds.lua
#include ./constants/components.lua
#include ./constants/updateOrder.lua
#include ./constants/drawOrder.lua

#include ./config/game.lua
#include ./config/players.lua
#include ./config/texts.lua

#include ./types/direction.lua
#include ./types/component.lua
#include ./types/updatable.lua
#include ./types/drawable.lua

#include ./containers/entity.lua
#include ./components/transform.lua
#include ./components/movement.lua
#include ./components/sprite.lua
#include ./components/text.lua
#include ./components/input.lua

#include ./managers/entities.lua

function _init()
    text = Entity.init()
    text:addComponent(Transform.init(SCREEN.WIDTH / 2, 16))
    text:addComponent(Text.init("Hello, PICO-8", COLOR.DARK_BLUE, true, true))

    player = Entity.init()
    player:addComponent(Transform.init(SCREEN.WIDTH / 2, SCREEN.HEIGHT / 2))
    player:addComponent(Sprite.init(SPRITE.STAR, SPRITE_SIZE.SMALL))
    player:addComponent(Movement.init(2))
    player:addComponent(Input.init(PLAYER.ONE))
end

function _update()
    player:update()
end

function _draw()
    cls(GAME_CONFIG.BACKGROUND)
    text:draw()
    player:draw()

    local fps = stat(7)
    local cpu = flr(stat(1) * 1000) / 10
    local mem = flr((stat(0) / 2048) * 1000) / 10
    local info = "FPS:"..fps.."\nCPU:"..cpu.."%\nRAM:"..mem.."%"
    print(info, 2, 2, COLOR.GREEN)
end
