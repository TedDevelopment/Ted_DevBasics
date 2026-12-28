local config = lib.load('config.features.discord')

if not config.EnableDiscordStatus then
    return
end

CreateThread(function()
    SetDiscordAppId(config.ApplicationId)
    SetDiscordRichPresenceAsset(config.LargeImageName)

    while true do
        local playerCount = lib.callback.await('teddev:basics:getPlayerCount', false) or #GetActivePlayers()
        local playerName = GetPlayerName(cache.playerId) or 'Player'

        SetRichPresence(('%s players'):format(playerCount))
        SetDiscordRichPresenceAssetText(('[%s] %s'):format(cache.serverId, playerName))
        SetDiscordRichPresenceAction(0, 'Discord', config.DiscordInvite)
        SetDiscordRichPresenceAction(1, 'Store', config.StoreLink)

        Wait(60000)
    end
end)
