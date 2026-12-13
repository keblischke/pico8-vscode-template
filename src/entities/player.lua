--- Player entity for the game.

--- Player entity.
---@class Player
---@field private _mapping PlayerMappings Internal plyer mapping.
---@field private _x integer X position in pixels.
---@field private _y integer Y position in pixels.
---@field private _sprite integer Player sprite.
---@field private _size integer Player sprite size.
---@field private _speed integer Movement speed.
---@export
local Player = {}
Player.__index = Player

--- Initialize a new player.
---@param mapping PlayerMappings Internal plyer mapping.
---@param x integer Starting X position in pixels.
---@param y integer Starting Y position in pixels.
---@param sprite integer Player sprite.
---@param size integer Player sprite size.
---@param speed integer Movement speed.
--- @return Player player The initialized player.
function Player.init(mapping, x, y, sprite, size, speed)
    local self = setmetatable({}, Player)

    self._mapping = mapping
    self._x = x
    self._y = y
    self._sprite = sprite
    self._size = size
    self._speed = speed

    return self
end

--- Update the state of the player.
---@param movesLeft boolean Whether to move left.
---@param movesRight boolean Whether to move right.
---@param movesUp boolean Whether to move up.
---@param movesDown boolean Whether to move down.
---@param playsSound boolean Whether to play sound.
function Player:update(movesLeft, movesRight, movesUp, movesDown, playsSound)
    if movesLeft then
        self._x -= self._speed
    elseif movesRight then
        self._x += self._speed
    end

    if movesUp then
        self._y -= self._speed
    elseif movesDown then
        self._y += self._speed
    end

    if playsSound then
        sfx(SOUND.BLIP)
    end
end

--- Draw the player to the screen.
function Player:draw()
    spr(self._sprite, self._x - self._size / 2, self._y - self._size / 2)
end
