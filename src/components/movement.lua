--- Movement component.
---@class Movement: Updatable
---@field private _dx number The horizontal movement direction.
---@field private _dy number The vertical movement direction.
---@field private _speed number The movement speed per frame in pixels.
---@field private _entity Entity? The movement's component entity to reference.
---@export
local Movement = {}
Movement.__index = Movement
Movement.TYPE = COMPONENT.MOVEMENT
Movement.UPDATE_ORDER = UPDATE_ORDER.MOVEMENT

--- Initialize a new movement component.
---@param speed number The movement speed per frame in pixels.
---@return Movement movement The initialized movement component.
function Movement.init(speed)
    return setmetatable({
        _dx = 0,
        _dy = 0,
        _speed = speed,
        _entity = nil,
    }, Movement)
end

--- Update the transform component's state.
function Movement:update()
    if self._dx == 0 and self._dy == 0 then
        return
    end

    SignalManager.emit(
        SIGNAL.MOVEMENT_REQUESTED,
        self._entity,
        self._dx * self._speed,
        self._dy * self._speed
    )

    self._dx = 0
    self._dy = 0
end

--- Trigger the movement component's attachment hook.
---@param entity Entity The movement component's entity to reference.
function Movement:onAttach(entity)
    self._entity = entity

    SignalManager.connect(SIGNAL.DIRECTION_REQUESTED, entity, self, self.move)
end

--- Trigger the movement component's detachment hook.
---@param entity Entity The movement component's entity to reference.
function Movement:onDetach(entity)
    self._entity = nil

    SignalManager.disconnect(SIGNAL.DIRECTION_REQUESTED, entity, self)
end

--- Get the movement component's speed.
---@return number speed The movement speed per frame in pixels.
function Movement:getSpeed()
    return self._speed
end

--- Set the movement component's speed.
---@param speed number The movement speed per frame in pixels.
function Movement:setSpeed(speed)
    self._speed = speed
end

--- Move the referenced transform component in the specified direction.
---@param dx Direction? The horizontal movement direction (defaults to 0).
---@param dy Direction? The vertical movement direction (defaults to 0).
function Movement:move(dx, dy)
    dx = dx or 0
    dy = dy or 0

    if dx != 0 and dy != 0 then
        dx *= 0.7071
        dy *= 0.7071
    end

    self._dx = dx
    self._dy = dy
end
