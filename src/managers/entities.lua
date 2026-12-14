--- Global entity manager.
---@export
local EntityManager = {

    --- The next available entity ID.
    ---@private
    ---@type integer
    _nextId = 1,

    --- The entities of the entity manager.
    ---@private
    ---@type Entity[]
    _entities = {},

    --- The entities of the entity manager that are deactivated.
    ---@private
    ---@type table<integer, boolean>
    _deads = {},

}

--- Create an entity.
---@param ... Component The components to add to the entity.
---@return Entity entity The created entity.
function EntityManager.create(...)
    local nextId
    local entity
    local deads = EntityManager._deads
    local nextDeadId = next(deads) --[[@as integer]]

    if nextDeadId then
        nextId = nextDeadId
        EntityManager._deads[nextId] = nil
        entity = EntityManager._entities[nextId]:activate()
    else
        nextId = EntityManager._nextId
        EntityManager._nextId += 1
        entity = Entity.init(nextId)
        EntityManager._entities[nextId] = entity
    end

    for component in all({...}) do
        entity:addComponent(component)
    end

    return entity
end

--- Update all alive updatable entities.
function EntityManager.update()
    for entity in all(EntityManager._entities) do
        entity:update()
    end
end

--- Draw all alive drawable entities.
function EntityManager.draw()
    for entity in all(EntityManager._entities) do
        entity:draw()
    end
end
