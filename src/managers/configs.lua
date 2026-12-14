--- Global config manager.
---@export
local ConfigManager = {}

--- Load entities from the configuration.
function ConfigManager.loadEntities()
    for config in all(ENTITY_CONFIG) do
        local entity = EntityManager.create()

        if config.TRANSFORM then
            entity:addComponent(Transform.init(
                config.TRANSFORM.X,
                config.TRANSFORM.Y
            ))
        end

        if config.MOVEMENT then
            entity:addComponent(Movement.init(
                config.MOVEMENT.SPEED
            ))
        end

        if config.INPUT then
            entity:addComponent(Input.init(
                config.INPUT.PLAYER
            ))
        end

        if config.SPRITE then
            entity:addComponent(Sprite.init(
                config.SPRITE.IMAGE,
                config.SPRITE.SIZE
            ))
        end

        if config.TEXT then
            entity:addComponent(Text.init(
                config.TEXT.CONTENT,
                config.TEXT.COLOR,
                config.TEXT.IS_WIDE,
                config.TEXT.IS_TALL
            ))
        end
    end
end
