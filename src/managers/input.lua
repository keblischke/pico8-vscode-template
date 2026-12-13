--- Global input manager.
---@class InputManager
---@field private _player PlayerMappings The player to control.
---@field leftJustPressed boolean Whether left was just pressed.
---@field leftIsPressed boolean Whether left is currently pressed.
---@field rightJustPressed boolean Whether right was just pressed.
---@field rightIsPressed boolean Whether right is currently pressed.
---@field upJustPressed boolean Whether up was just pressed.
---@field upIsPressed boolean Whether up is currently pressed.
---@field downJustPressed boolean Whether down was just pressed.
---@field downIsPressed boolean Whether down is currently pressed.
---@field oJustPressed boolean Whether O was just pressed.
---@field oIsPressed boolean Whether O is currently pressed.
---@field xJustPressed boolean Whether X was just pressed.
---@field xIsPressed boolean Whether X is currently pressed.
---@export
local InputManager = {}
InputManager.__index = InputManager

--- Initialize a new input manager.
---@param player PlayerMappings The player to control.
---@return InputManager input The initialized input manager.
function InputManager.init(player)
    local self = setmetatable({}, InputManager)

    self._player = player

    self.leftJustPressed = false
    self.leftIsPressed = false
    self.rightJustPressed = false
    self.rightIsPressed = false
    self.upJustPressed = false
    self.upIsPressed = false
    self.downJustPressed = false
    self.downIsPressed = false
    self.oJustPressed = false
    self.oIsPressed = false
    self.xJustPressed = false
    self.xIsPressed = false

    return self
end

--- Update the state of the controller.
function InputManager:update()
    self.leftIsPressed = btn(BUTTON.LEFT, self._player) --[[@as boolean]]
    self.leftJustPressed = btnp(BUTTON.LEFT, self._player)

    self.rightIsPressed = btn(BUTTON.RIGHT, self._player) --[[@as boolean]]
    self.rightJustPressed = btnp(BUTTON.RIGHT, self._player)

    self.upIsPressed = btn(BUTTON.UP, self._player) --[[@as boolean]]
    self.upJustPressed = btnp(BUTTON.UP, self._player)

    self.downIsPressed = btn(BUTTON.DOWN, self._player) --[[@as boolean]]
    self.downJustPressed = btnp(BUTTON.DOWN, self._player)

    self.oIsPressed = btn(BUTTON.O, self._player) --[[@as boolean]]
    self.oJustPressed = btnp(BUTTON.O, self._player)

    self.xIsPressed = btn(BUTTON.X, self._player) --[[@as boolean]]
    self.xJustPressed = btnp(BUTTON.X, self._player)
end
