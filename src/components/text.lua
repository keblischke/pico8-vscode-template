--- Text component.
---@class Text: Drawable
---@field private _content string The original text.
---@field private _formattedContent string The formatted text to draw.
---@field private _width integer The text width in pixels.
---@field private _height integer The text height in pixels.
---@field private _color ColorMappings The text color.
---@field private _isWide boolean Whether to use wide text.
---@field private _isTall boolean Whether to use tall text.
---@field private _transform Transform? The transform component to draw on.
---@export
local Text = {}
Text.__index = Text
Text.TYPE = COMPONENT.TEXT

--- Initialize a new text component.
---@param content string The text to draw.
---@param color ColorMappings The text color.
---@param isWide boolean Whether to use wide text (defaults to false).
---@param isTall boolean Whether to use tall text (defaults to false).
---@return Text text The initialized text component.
function Text.init(content, color, isWide, isTall)
    local self = setmetatable({
        _content = "",
        _formattedContent = "",
        _width = 0,
        _height = 0,
        _color = color,
        _isWide = isWide,
        _isTall = isTall,
        _transform = nil,
    }, Text)

    self:setContent(content)

    return self
end

--- Draw the text component to the screen.
function Text:draw()
    assert(self._transform, "Text component couldn't access transform component")

    local x, y = self._transform:getPosition()

    print(
        self._formattedContent,
        x - self._width / 2,
        y - self._height / 2,
        self._color
    )
end

--- Trigger the text component's attachment hook.
---@param entity Entity The text component's entity to reference.
function Text:onAttach(entity)
    self._transform = entity:getComponent(COMPONENT.TRANSFORM) --[[@as Transform]]

    assert(self._transform, "Text component couldn't attach to transform component")
end

--- Trigger the text component's detachment hook.
function Text:onDetach()
    self._transform = nil
end

--- Get the content drawn by the text component.
---@return string content The content drawn by the text component.
function Text:getContent()
    return self._content
end

--- Set the text drawn by the text component.
---@param content string The text content to draw.
---@param isWide boolean? Whether to use wide text (defaults to its current value).
---@param isTall boolean? Whether to use tall text (defaults to its current value).
function Text:setContent(content, isWide, isTall)
    if isWide != nil then
        self._isWide = isWide
    end

    if isTall != nil then
        self._isTall = isTall
    end

    self._content = content

    self._width = #content * (self._isWide and FONT_SIZES.WIDTH.WIDE or FONT_SIZES.WIDTH.NORMAL)
    self._height = self._isTall and FONT_SIZES.HEIGHT.TALL or FONT_SIZES.HEIGHT.NORMAL

    if self._isTall then
        content = "\^t" .. content
    end

    if self._isWide then
        content = "\^w" .. content
    end

    self._formattedContent = content
end

--- Get the dimensions of the text.
---@return integer width The text width in pixels.
---@return integer height The text height in pixels.
function Text:getSize()
    return self._width, self._height
end

--- Get the text component's color.
---@return ColorMappings color The text color.
function Text:getColor()
    return self._color
end

--- Set the text component's color.
---@param color ColorMappings The text color.
function Text:setColor(color)
    self._color = color
end
