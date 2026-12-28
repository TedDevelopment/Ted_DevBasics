local config = lib.load('config.features.handsup')

if not config.EnableHandsUp then
    return
end

local animation = {
    dict = 'random@mugging3',
    name = 'handsup_standing_base'
}

local active = false

local function canRaiseHands(ped)
    return IsPedOnFoot(ped)
        and not IsPedInAnyVehicle(ped, false)
        and not IsPedSwimming(ped)
        and not IsPedShooting(ped)
        and not IsPedClimbing(ped)
        and not IsPedCuffed(ped)
        and not IsPedDiving(ped)
        and not IsPedFalling(ped)
        and not IsPedJumping(ped)
        and not IsPedRunning(ped)
        and not IsPedUsingAnyScenario(ped)
        and not IsPedInParachuteFreeFall(ped)
end

CreateThread(function()
    if not lib.requestAnimDict(animation.dict, 5000) then
        return
    end

    while true do
        local ped = cache.ped

        if active and canRaiseHands(ped) then
            if not IsEntityPlayingAnim(ped, animation.dict, animation.name, 3) then
                TaskPlayAnim(ped, animation.dict, animation.name, 2.5, -2.5, -1, 49, 0.0, false, false, false)
            end
            Wait(0)
        else
            if IsEntityPlayingAnim(ped, animation.dict, animation.name, 3) then
                ClearPedSecondaryTask(ped)
            end
            Wait(150)
        end
    end
end)

RegisterCommand('+' .. config.CommandName, function()
    active = true
end, false)

RegisterCommand('-' .. config.CommandName, function()
    active = false
end, false)

RegisterKeyMapping('+' .. config.CommandName, 'Raise hands', 'keyboard', config.Keybind)
