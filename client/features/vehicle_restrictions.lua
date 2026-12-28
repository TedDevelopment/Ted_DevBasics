local config = lib.load('config.features.vehicle_restrictions')

if not config.EnableAntiTheft or #config.RestrictedVehicles == 0 then
    return
end

local restrictedModels = {}
local warned = false

for _, model in ipairs(config.RestrictedVehicles) do
    restrictedModels[model] = true
end

CreateThread(function()
    while true do
        local ped = cache.ped
        local vehicle = GetVehiclePedIsIn(ped, false)

        if vehicle ~= 0 and GetPedInVehicleSeat(vehicle, -1) == ped then
            local model = GetEntityModel(vehicle)

            if restrictedModels[model] then
                if not warned then
                    ShowNotification('You are not allowed to drive this vehicle')
                    warned = true
                end

                TaskLeaveVehicle(ped, vehicle, 0)
                Wait(750)
            else
                warned = false
            end
        else
            warned = false
        end

        if vehicle == 0 then
            Wait(1000)
        else
            Wait(500)
        end
    end
end)
