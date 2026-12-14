--- Global signal manager.
---@export
local SignalManager = {

    --- The signal manager's connections.
    ---@private
    ---@type table<SignalMappings, table<Scope, Signal[]>>
    _connections = {}

}

--- Connect a signal.
---@param signal SignalMappings The signal to connect.
---@param scope Scope The scope of the signal to connect.
---@param owner table The owner of the signal.
---@param callback function The callback to execute on emit.
function SignalManager.connect(signal, scope, owner, callback)
    local scopes = SignalManager._connections[signal]
    if not scopes then
        scopes = {}
        SignalManager._connections[signal] = scopes
    end

    local connections = scopes[scope]
    if not connections then
        connections = {}
        scopes[scope] = connections
    end

    add(connections, {
        owner = owner,
        callback = callback,
    })
end

--- Disconnect an owner from a signal.
---@param signal SignalMappings The signal to disconnect.
---@param scope Scope The scope of the signal to disconnect.
---@param owner table The owner of the signal.
function SignalManager.disconnect(signal, scope, owner)
    local scopes = SignalManager._connections[signal]
    if not scopes then
        return
    end

    local connections = scopes[scope]
    if not connections then
        return
    end

    for i = #connections, 1, -1 do
        if connections[i].owner == owner then
            deli(connections, i)
        end
    end

    if #connections == 0 then
        scopes[scope] = nil
    end

    if not next(scopes) then
        SignalManager._connections[signal] = nil
    end
end

--- Disconnect an owner from all signals.
---@param owner table The owner to disconnect.
function SignalManager.disconnectOwner(owner)
    for signal, scopes in pairs(SignalManager._connections) do
        for scope in pairs(scopes) do
            SignalManager.disconnect(signal, scope, owner)
        end
    end
end

--- Disconnect all signals within a scope.
---@param scope Scope The scope to disconnect.
function SignalManager.disconnectScope(scope)
    for signal, scopes in pairs(SignalManager._connections) do
        scopes[scope] = nil

        if not next(scopes) then
            SignalManager._connections[signal] = nil
        end
    end
end

--- Emit a signal.
---@param signal SignalMappings The signal to emit.
---@param scope Scope The scope of the signal to emit.
---@param ... any The arguments to pass to the signal callbacks.
function SignalManager.emit(signal, scope, ...)
    local scopes = SignalManager._connections[signal]
    if not scopes then
        return
    end

    local connections = scopes[scope]
    if not connections then
        return
    end

    for connection in all(connections) do
        connection.callback(connection.owner, ...)
    end
end

--- Disconnect all signals.
function SignalManager.clear()
    SignalManager._connections = {}
end
