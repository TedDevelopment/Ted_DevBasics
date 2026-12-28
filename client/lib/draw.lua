function Draw3DText(x, y, z, value, player)
    local onScreen, screenX, screenY = World3dToScreen2d(x, y, z)
    if not onScreen then
        return
    end

    local camera = GetGameplayCamCoords()
    local distance = #(vector3(x, y, z) - camera)
    if distance < 0.01 then
        distance = 0.01
    end

    local scale = (1.8 / distance) * (1.0 / GetGameplayCamFov()) * 100.0

    SetTextScale(scale, scale)
    SetTextFont(4)
    SetTextProportional(true)
    local talking = NetworkIsPlayerTalking(player)
    SetTextColour(255, talking and 60 or 255, talking and 60 or 255, 255)
    SetTextCentre(true)
    SetTextOutline()
    BeginTextCommandDisplayText('STRING')
    AddTextComponentSubstringPlayerName(tostring(value))
    EndTextCommandDisplayText(screenX, screenY)
end
