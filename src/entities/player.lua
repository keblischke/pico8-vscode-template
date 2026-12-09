--- Player entity for the game.

--- Player entity.
---@class Player
---@field x integer X position in pixels.
---@field y integer Y position in pixels.
---@field radius integer Radius in pixels.
---@field color integer Circle color.
---@field speed integer Movement speed.
---@export
local Player = {}
Player.__index = Player

--- Initialize a new player.
---@param x integer Starting X position in pixels.
---@param y integer Starting Y position in pixels.
---@param radius integer Radius in pixels.
---@param color integer Circle color.
---@param speed integer Movement speed.
--- @return Player player The initialized player.
function Player.init(x, y, radius, color, speed)
    local self = setmetatable({}, Player)

    self.x = x
    self.y = y
    self.radius = radius
    self.color = color
    self.speed = speed

    return self
end

--- Update the state of the player.
---@param movesLeft boolean Whether to move left.
---@param movesRight boolean Whether to move right.
---@param movesUp boolean Whether to move up.
---@param movesDown boolean Whether to move down.
function Player:update(movesLeft, movesRight, movesUp, movesDown)
    if movesLeft then
        self.x -= self.speed
    elseif movesRight then
        self.x += self.speed
    end

    if movesUp then
        self.y -= self.speed
    elseif movesDown then
        self.y += self.speed
    end
end

--- Draw the player to the screen.
function Player:draw()
    circfill(self.x, self.y, self.radius,self.color)
end
