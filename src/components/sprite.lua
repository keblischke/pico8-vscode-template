--- Sprite component.
---@class Sprite: Drawable
---@field private _image SpriteMappings The sprite to draw.
---@field private _size SpriteSizes The size of the sprite to draw.
---@field private _transform Transform? The transform component to draw on.
---@export
local Sprite = {}
Sprite.__index = Sprite
Sprite.TYPE = COMPONENT.SPRITE

--- Initialize a new sprite component.
---@param image SpriteMappings The sprite to draw.
---@param size SpriteSizes The size of the sprite to draw.
---@return Sprite sprite The initialized sprite component.
function Sprite.init(image, size)
    return setmetatable({
        _image = image,
        _size = size,
        _transform = nil,
    }, Sprite)
end

--- Draw the sprite component to the screen.
function Sprite:draw()
    assert(self._transform, "Sprite component couldn't access transform component")

    local x, y = self._transform:getPosition()
    local size = self._size

    spr(
        self._image,
        x - size / 2,
        y - size / 2,
        size,
        size
    )
end

--- Trigger the sprite component's attachment hook.
---@param entity Entity The sprite component's entity to reference.
function Sprite:onAttach(entity)
    self._transform = entity:getComponent(COMPONENT.TRANSFORM) --[[@as Transform]]

    assert(self._transform, "Sprite component couldn't attach to transform component")
end

--- Trigger the sprite component's detachment hook.
function Sprite:onDetach()
    self._transform = nil
end

--- Get the sprite drawn by the sprite component.
---@return SpriteMappings image The sprite drawn by the sprite component.
function Sprite:getImage()
    return self._image
end

--- Set the sprite drawn by the sprite component.
---@param image SpriteMappings The sprite drawn by the sprite component.
---@param size? SpriteSizes The size of the sprite to draw (defaults to its current size).
function Sprite:setImage(image, size)
    self._image = image
    self._size = size or self._size
end

--- Get the size of the sprite drawn by the sprite component.
---@return SpriteSizes size The size of the sprite drawn by the sprite component.
function Sprite:getSize()
    return self._size
end
