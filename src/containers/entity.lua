--- Entity acting as component container and orchestrator.
---@class Entity
---@field private _components table<ComponentMappings, Component> The entity's components.
---@field private _updatables Updatable[] The entity's updatable components.
---@field private _drawables Drawable[] The entity's drawable components.
---@export
local Entity = {}
Entity.__index = Entity

--- Initialize a new entity.
---@return Entity entity The initialized entity.
function Entity.init()
    return setmetatable({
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

--- Add a component to the entity.
---@generic T: Component
---@param component T The component to add.
---@return T component The added component or the existing one if it already exists.
function Entity:addComponent(component)
    local type = component.TYPE

    if self._components[type] == component then
        return component
    end
    self._components[type] = component

    if component.update then
        add(self._updatables, component)
    end

    if component.draw then
        add(self._drawables, component)
    end

    if component.onAttach then
        component:onAttach(self)
    end

    return component
end

--- Remove a component from the entity.
---@param type ComponentMappings The component to remove.
function Entity:removeComponent(type)
    local component = self._components[type]
    if not component then
        return
    end

    self._components[type] = nil

    del(self._updatables, component)
    del(self._drawables, component)

    if component.onDetach then
        component:onDetach(self)
    end
end

--- Check whether the entity has a component.
---@param type ComponentMappings The component to check for.
---@return boolean hasComponent whether the entity has a component.
function Entity:hasComponent(type)
    return self._components[type] != nil
end

--- Get a component from the entity.
---@generic T: Component
---@param type ComponentMappings The component to check for.
---@return T Component | nil component The component to get.
function Entity:getComponent(type)
    return self._components[type]
end

--- Remove all components from the entity.
function Entity:clear()
    for type in pairs(self._components) do
        self:removeComponent(type)
    end
end
