--- Global input manager.
---@class InputManager
---@field private _players table<PlayerMappings> The players to control.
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
---@return InputManager input The initialized input manager.
function InputManager.init()
    local self = setmetatable({}, InputManager)

    self._players = {}
    for config in all(PLAYER_CONFIG) do
        add(self._players, config.MAPPING)
    end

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
    for player in all(self._players) do
        self.leftIsPressed = btn(BUTTON.LEFT, player) --[[@as boolean]]
        self.leftJustPressed = btnp(BUTTON.LEFT, player)

        self.rightIsPressed = btn(BUTTON.RIGHT, player) --[[@as boolean]]
        self.rightJustPressed = btnp(BUTTON.RIGHT, player)

        self.upIsPressed = btn(BUTTON.UP, player) --[[@as boolean]]
        self.upJustPressed = btnp(BUTTON.UP, player)

        self.downIsPressed = btn(BUTTON.DOWN, player) --[[@as boolean]]
        self.downJustPressed = btnp(BUTTON.DOWN, player)

        self.oIsPressed = btn(BUTTON.O, player) --[[@as boolean]]
        self.oJustPressed = btnp(BUTTON.O, player)

        self.xIsPressed = btn(BUTTON.X, player) --[[@as boolean]]
        self.xJustPressed = btnp(BUTTON.X, player)
    end
end
