local config = lib.load('config.features.blips')

if not config.EnableCustomBlips then
    return
end

for _, entry in ipairs(config.Blips) do
    local blip = AddBlipForCoord(entry.coords.x, entry.coords.y, entry.coords.z)

    SetBlipSprite(blip, entry.id)
    SetBlipDisplay(blip, 4)
    SetBlipScale(blip, entry.scale)
    SetBlipColour(blip, entry.colour)
    SetBlipAsShortRange(blip, true)

    BeginTextCommandSetBlipName('STRING')
    AddTextComponentString(entry.title)
    EndTextCommandSetBlipName(blip)
end
