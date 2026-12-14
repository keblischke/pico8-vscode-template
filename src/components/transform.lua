--- Transform component.
---@class Transform: Component
---@field private _x number The X position in pixels.
---@field private _y number The Y position in pixels.
---@field private _entity Entity? The transform's component entity to reference.
---@export
local Transform = {}
Transform.__index = Transform
Transform.TYPE = COMPONENT.TRANSFORM

--- Initialize a new transform component.
---@param x number The X position in pixels.
---@param y number The Y position in pixels.
---@return Transform transform The initialized transform component.
function Transform.init(x, y)
    return setmetatable({
        _x = x,
        _y = y,
        _entity = nil,
    }, Transform)
end

--- Trigger the transform component's attachment hook.
---@param entity Entity The transform component's entity to reference.
function Transform:onAttach(entity)
    self._entity = entity

    SignalManager.connect(SIGNAL.MOVEMENT_REQUESTED, entity, self, self.translate)
end

--- Trigger the transform component's detachment hook.
---@param entity Entity The transform component's entity to reference.
function Transform:onDetach(entity)
    self._entity = nil

    SignalManager.disconnect(SIGNAL.MOVEMENT_REQUESTED, entity, self)
end

--- Get the transform component's position.
---@return number x The X position in pixels.
---@return number y The Y position in pixels.
function Transform:getPosition()
    return self._x, self._y
end

--- Set the transform component's position.
---@param x number? The X position in pixels (defaults to its current position).
---@param y number? The Y position in pixels (defaults to its current position).
function Transform:setPosition(x, y)
    self._x = x or self._x
    self._y = y or self._y
end

--- Translate the transform component's position by delta.
---@param dx number? The X delta in pixels (defaults to 0).
---@param dy number? The Y delta in pixels (defaults to 0).
function Transform:translate(dx, dy)
    self._x += dx or 0
    self._y += dy or 0
end
