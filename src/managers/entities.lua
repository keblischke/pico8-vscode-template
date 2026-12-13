--- Global entity manager.
---@class EntityManager
---@field private _players table<integer, Player> The managed player entities.
---@field private _texts table<integer, Text> The managed text entities.
---@export
local EntityManager = {}
EntityManager.__index = EntityManager

--- Initialize a new entity manager.
---@return EntityManager entities The initialized entity manager.
function EntityManager.init()
    local self = setmetatable({}, EntityManager)

    self._players = {}
    for config in all(PLAYER_CONFIG) do
        add(self._players, Player.init(
            config.MAPPING,
            config.START_X,
            config.START_Y,
            config.SPRITE,
            config.SIZE,
            config.SPEED
        ))
    end

    self._texts = {}
    for config in all(TEXT_CONFIG) do
        add(self._texts, Text.init(
            config.CONTENT,
            config.X,
            config.Y,
            config.COLOR,
            config.IS_WIDE,
            config.IS_TALL
        ))
    end

    return self
end

function EntityManager:update()
    for player in all(self._players) do
        player:update(
            input.leftIsPressed,
            input.rightIsPressed,
            input.upIsPressed,
            input.downIsPressed,
            input.oJustPressed
        )
    end
end

function EntityManager:draw()
    for text in all(self._texts) do
        text:draw()
    end

    for player in all(self._players) do
        player:draw()
    end
end
