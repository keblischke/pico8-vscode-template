--- Global signal manager.
---@export
local SignalManager = {

    --- The signal manager's connections.
    ---@private
    ---@type table<SignalMappings, Signal[]>
    _connections = {}

}

--- Connect a signal.
---@param signal SignalMappings The signal to connect.
---@param owner Component The owner of the signal.
---@param callback function The callback of execute on emit.
function SignalManager.connect(signal, owner, callback)
    local connections = SignalManager._connections[signal]

    if not connections then
        connections = {}
        SignalManager._connections[signal] = connections
    end

    add(connections, {
        owner = owner,
        callback = callback,
    })
end

--- Disconnect a signal.
---@param signal SignalMappings The signal to disconnect.
---@param owner Component The owner of the signal.
function SignalManager.disconnect(signal, owner)
    local connections = SignalManager._connections[signal]

    if not connections then
        return
    end

    for i = #connections, 1, -1 do
        if connections[i].owner == owner then
            deli(connections, i)
        end
    end
end

--- Emit a signal.
---@param signal SignalMappings The signal to connect.
---@param ... any The arguments for the signal callback.
function SignalManager.emit(signal, ...)
    local connections = SignalManager._connections[signal]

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
