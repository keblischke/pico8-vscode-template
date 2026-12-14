--- Game entry point.

#include ./constants/screen.lua
#include ./constants/buttons.lua
#include ./constants/players.lua
#include ./constants/colors.lua
#include ./constants/sprites.lua
#include ./constants/fonts.lua
#include ./constants/sounds.lua
#include ./constants/signals.lua
#include ./constants/components.lua
#include ./constants/updateOrder.lua
#include ./constants/drawOrder.lua

#include ./config/entities.lua

#include ./types/direction.lua
#include ./types/component.lua
#include ./types/updatable.lua
#include ./types/drawable.lua
#include ./types/signal.lua
#include ./types/scope.lua

#include ./managers/signals.lua

#include ./containers/entity.lua
#include ./components/transform.lua
#include ./components/movement.lua
#include ./components/sprite.lua
#include ./components/text.lua
#include ./components/input.lua

#include ./managers/entities.lua
#include ./managers/configs.lua

function _init()
    ConfigManager.loadEntities()
end

function _update()
    EntityManager.update()
end

function _draw()
    cls(COLOR.BLACK)

    EntityManager.draw()

    local fps = stat(7)
    local cpu = flr(stat(1) * 1000) / 10
    local mem = flr((stat(0) / 2048) * 1000) / 10
    local info = "FPS:"..fps.."\nCPU:"..cpu.."%\nRAM:"..mem.."%"
    print(info, 2, 2, COLOR.GREEN)
end
