--- Text entity for the game.

--- Text entity.
---@class Text
---@field private _content string Text content.
---@field private _width integer Text width in pixels.
---@field private _height integer Text height in pixels.
---@field private _x integer X center position in pixels.
---@field private _y integer Y center position in pixels.
---@field private _color ColorMappings Text color.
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

    self._content = ""
    self._width = 0
    self._height = 0
    self._x = x
    self._y = y
    self._color = color or COLOR.WHITE

    self:setContent(content, isWide, isTall)

    return self
end

--- Draw the text to the screen.
function Text:draw()
    print(self._content, self._x, self._y, self._color)
end

--- Set the text's content and recalculate its center position accordingly.
---@param content string Text content
---@param isWide boolean? Whether to use wide text. Retains the current value when omitted.
---@param isTall boolean? Whether to use tall text. Retains the current value when omitted.
function Text:setContent(content, isWide, isTall)
    self._content = content
    self._isWide = isWide or self._isWide
    self._isTall = isTall or self._isTall

    self._width = #content * (self._isWide and FONT_SIZES.WIDTH.WIDE or FONT_SIZES.WIDTH.NORMAL)
    self._height = self._isTall and FONT_SIZES.HEIGHT.TALL or FONT_SIZES.HEIGHT.NORMAL

    if self._isTall then
        self._content = "\^t" .. self._content
    end

    if self._isWide then
        self._content = "\^w" .. self._content
    end

    self:setPosition(self._x, self._y)
end

--- Set the text's center position in pixels.
---@param x integer X position in pixels.
---@param y integer Y position in pixels.
function Text:setPosition(x, y)
    self._x = x - self._width / 2
    self._y = y - self._height / 2
end
