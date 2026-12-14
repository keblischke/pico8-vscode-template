--- Entity acting as component container and orchestrator.
---@class Entity
---@field private _id integer The entities unique ID.
---@field private _isAlive boolean Whether the entity is alive and active.
---@field private _components table<ComponentMappings, Component> The entity's components.
---@field private _updatables Updatable[] The entity's updatable components.
---@field private _drawables Drawable[] The entity's drawable components.
---@export
local Entity = {}
Entity.__index = Entity

--- Initialize a new entity.
---@param id integer The entities unique ID.
---@return Entity entity The initialized entity.
function Entity.init(id)
    return setmetatable({
        _id = id,
        _isAlive = true,
        _components = {},
        _updatables = {},
        _drawables = {},
    }, Entity)
end

--- Update the states of the entity's updatable components.
function Entity:update()
    for updatable in all(self._updatables) do
        updatable:update()
    end
end

--- Draw the entity's drawable components to the screen.
function Entity:draw()
    for drawable in all(self._drawables) do
        drawable:draw()
    end
end

--- Add an updatable component in update order.
---@private
---@param component Updatable The component to add.
function Entity:_addUpdatable(component)
    local order = component.UPDATE_ORDER or 1000
    local updatables = self._updatables

    for i = 1, #updatables do
        local other = updatables[i]

        if order < (other.UPDATE_ORDER or 1000) then
            add(updatables, component, i)
            return
        end
    end

    add(updatables, component)
end

--- Add a drawable component in draw order.
---@private
---@param component Drawable The component to add.
function Entity:_addDrawable(component)
    local order = component.DRAW_ORDER or 1000
    local drawables = self._drawables

    for i = 1, #drawables do
        local other = drawables[i]

        if order < (other.DRAW_ORDER or 1000) then
            add(drawables, component, i)
            return
        end
    end

    add(drawables, component)
end

--- Add or overwrite a component of the entity.
---@generic T: Component
---@param component T The component to add.
---@return T component The added component.
function Entity:addComponent(component)
    local type = component.TYPE
    if self._components[type] == component then
        return component
    end

    self._components[type] = component

    if component.update then
        self:_addUpdatable(component --[[@as Updatable]])
    end

    if component.draw then
        self:_addDrawable(component --[[@as Drawable]])
    end

    if component.onAttach then
        component:onAttach(self)
    end

    return component
end

--- Remove a component from the entity.
---@param type ComponentMappings The component type to remove.
function Entity:removeComponent(type)
    local component = self._components[type]

    self._components[type] = nil

    del(self._updatables, component)
    del(self._drawables, component)

    if component.onDetach then
        component:onDetach(self)
    end
end

--- Check whether the entity has a component.
---@param type ComponentMappings The component type to check for.
---@return boolean hasComponent Whether the entity has the component.
function Entity:hasComponent(type)
    return self._components[type] ~= nil
end

--- Get a component from the entity.
---@param type ComponentMappings The component type to retrieve.
---@return Component? component The requested component.
function Entity:getComponent(type)
    return self._components[type]
end

--- Remove all components from the entity.
function Entity:clear()
    for type in pairs(self._components) do
        self:removeComponent(type)
    end
end

--- Check whether the entity is alive.
---@return boolean isAlive Whether the entity is alive.
function Entity:isAlive()
    return self._isAlive
end

--- Activate the entity.
---@return Entity entity The reactivated entity.
function Entity:activate()
    self._isAlive = true

    return self
end

--- Destroy the entity and deactivate it.
function Entity:destroy()
    self._isAlive = false
    self:clear()
end
