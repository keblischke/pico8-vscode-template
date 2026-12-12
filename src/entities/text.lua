--- Text entity for the game.

--- Text entity.
---@class Text
---@field private _content string Text content.
---@field private _x integer X center position in pixels.
---@field private _y integer Y center position in pixels.
---@field private _color integer Text color.
---@field private _isWide boolean Whether to use wide text.
---@field private _isTall boolean Whether to use tall text.
---@export
local Text = {}
Text.__index = Text

--- Initialize a new text.
---@param content string Text content.
---@param x integer Starting X center position in pixels.
---@param y integer Starting Y center position in pixels.
---@param color integer Text color.
---@param isWide boolean Whether to use wide text.
---@param isTall boolean Whether to use tall text.
---@return Text text The initialized text.
function Text.init(content, x, y, color, isWide, isTall)
    local self = setmetatable({}, Text)

    self._content = content
    self._x = x
    self._y = y
    self._isWide = isWide or false
    self._isTall = isTall or false
    self._color = color or COLOR.WHITE

    self:setContent(self._content)
    self:setPosition(self._x, self._y)

    return self
end

--- Draw the text to the screen.
function Text:draw()
    print(self._content, self._x, self._y, self._color)
end

--- Set the text's content.
---@param content string Text content
function Text:setContent(content)
    self._content = content

    if self._isTall then
        self._content = "\^t" .. self._content
    end

    if self._isWide then
        self._content = "\^w" .. self._content
    end
end

--- Set the text's center position in pixels.
---@param x integer X position in pixels.
---@param y integer Y position in pixels.
function Text:setPosition(x, y)
    local length = #self._content

    if self._isWide then
        length -= #"\^w"
    end
    if self._isTall then
        length -= #"\^t"
    end

    if self._isTall then
        self._y = y - FONT_SIZES.HEIGHT.TALL / 2
    else
        self._y = y - FONT_SIZES.HEIGHT.NORMAL / 2
    end

    if self._isWide then
        self._x = x - (length * FONT_SIZES.WIDTH.WIDE) / 2
    else
        self._x = x - (length * FONT_SIZES.WIDTH.NORMAL) / 2
    end
end
