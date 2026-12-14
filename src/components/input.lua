--- Input component.
---@class Input: Updatable
---@field private _player PlayerMappings The player to control.
---@field private _entity Entity? The input component's entity to reference.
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
        _entity = nil,
    }, Input)
end

--- Update the input component's state.
function Input:update()
    local player = self._player

    local dx = (btn(BUTTON.RIGHT, player) and 1 or 0) - (btn(BUTTON.LEFT, player) and 1 or 0)
    local dy = (btn(BUTTON.DOWN, player) and 1 or 0) - (btn(BUTTON.UP, player) and 1 or 0)

    if dx != 0 or dy != 0 then
        SignalManager.emit(SIGNAL.DIRECTION_REQUESTED, self._entity, dx, dy)
    end
end

--- Trigger the input component's attachment hook.
---@param entity Entity The input component's entity to reference.
function Input:onAttach(entity)
    self._entity = entity
end

--- Trigger the input component's detachment hook.
function Input:onDetach()
    self._entity = nil
end
