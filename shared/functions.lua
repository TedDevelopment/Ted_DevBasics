local config = lib.load('config.main')

function Debug(message)
    if config.Debug then
        print(('[TedDev] %s'):format(tostring(message)))
    end
end

function ShowNotification(message, playerId)
    local options = {
        description = tostring(message),
        position = 'top-right',
        type = 'inform'
    }

    if playerId then
        return lib.notify(playerId, options)
    end

    return lib.notify(options)
end
