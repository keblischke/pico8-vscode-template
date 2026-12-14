--- Input component.
---@class Input: Updatable
---@field private _player PlayerMappings The player to control.
---@field private _movement Movement? The movement component to control.
---@export
local Input = {}
Input.__index = Input
Input.TYPE = COMPONENT.INPUT
Input.UPDATE_ORDER = UPDATE_ORDER.INPUT

--- Initialize a new input component.
---@param player PlayerMappings The player to control.
---@return Input input The initialized input component.
function Input.init(player)
    return setmetatable({
        _player = player,
        _movement = nil,
    }, Input)
end

--- Update the input component's state.
function Input:update()
    local player = self._player

    local dx = (btn(BUTTON.RIGHT, player) and 1 or 0) - (btn(BUTTON.LEFT, player) and 1 or 0)
    local dy = (btn(BUTTON.DOWN, player) and 1 or 0) - (btn(BUTTON.UP, player) and 1 or 0)

    assert(self._movement, "Input component couldn't access movement component")

    self._movement:move(dx, dy)
end

--- Trigger the input component's attachment hook.
---@param entity Entity The input component's entity to reference.
function Input:onAttach(entity)
    self._movement = entity:getComponent(COMPONENT.MOVEMENT) --[[@as Movement]]

    assert(self._movement, "Input component couldn't attach to movement component")
end

--- Trigger the input component's detachment hook.
function Input:onDetach()
    self._movement = nil
end
