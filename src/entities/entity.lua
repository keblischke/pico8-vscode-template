--- Example entity for the game.

--- Generic entity.
---@class Entity
---@field x integer X position in pixels.
---@field y integer Y position in pixels.
---@field radius integer Radius in pixels.
---@field color integer Circle color.
---@field speed integer Movement speed.
---@export
local Entity = {}
Entity.__index = Entity

--- Initialize a new entity.
---@param x integer Starting X position in pixels.
---@param y integer Starting Y position in pixels.
---@param radius integer Radius in pixels.
---@param color integer Circle color.
---@param speed integer Movement speed.
--- @return Entity entity The initialized entity.
function Entity.init(x, y, radius, color, speed)
    local self = setmetatable({}, Entity)

    self.x = x
    self.y = y
    self.radius = radius
    self.color = color
    self.speed = speed

    return self
end

--- Update the state of the entity.
---@param left boolean Whether to move left.
---@param right boolean Whether to move right.
---@param up boolean Whether to move up.
---@param down boolean Whether to move down.
function Entity:update(left, right, up, down)
    if left then
        self.x -= self.speed
    elseif right then
        self.x += self.speed
    end

    if up then
        self.y -= self.speed
    elseif down then
        self.y += self.speed
    end
end

--Draw the entity to the screen.
function Entity:draw()
    circfill(self.x, self.y, self.radius,self.color)
end
