local config = lib.load('config.features.player_ids')

if not config.EnableToggleId then
    return
end

local visible = false
local drawDistance = config.DrawDistance or 30.0

local function drawNearbyPlayers(origin)
    local limit = drawDistance * drawDistance

    for _, player in ipairs(GetActivePlayers()) do
        local ped = GetPlayerPed(player)

        if ped ~= cache.ped and DoesEntityExist(ped) then
            local coords = GetEntityCoords(ped)
            local offset = coords - origin
            local distance = offset.x * offset.x + offset.y * offset.y + offset.z * offset.z

            if distance <= limit then
                Draw3DText(coords.x, coords.y, coords.z + 1.1, GetPlayerServerId(player), player)
            end
        end
    end
end

RegisterCommand('+' .. config.CommandName, function()
    visible = true

    if config.SoundSettings.play then
        PlaySoundFrontend(-1, config.SoundSettings.audioName, config.SoundSettings.audioRef, true)
    end
end, false)

RegisterCommand('-' .. config.CommandName, function()
    visible = false
end, false)

RegisterKeyMapping('+' .. config.CommandName, 'Show nearby player IDs', 'keyboard', config.Keybind)

CreateThread(function()
    while true do
        if not visible then
            Wait(200)
        else
            if config.DisableAllControls then
                DisableAllControlActions(0)
                EnableControlAction(0, 166, true)
            end

            local origin = GetEntityCoords(cache.ped)

            drawNearbyPlayers(origin)

            Wait(0)
        end
    end
end)
