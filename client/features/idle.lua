local config = lib.load('config.features.idle')

if not config.EnableCustomIdle then
    return
end

local idleDelay = 30000
local lastInput = GetGameTimer()
local currentAnimation
local controls = { 21, 22, 30, 31, 32, 33, 34, 35, 24, 25 }

local function getAnimation(ped)
    local model = GetEntityModel(ped)

    if model == `mp_m_freemode_01` then
        return config.AnimSettings.Male
    end

    if model == `mp_f_freemode_01` then
        return config.AnimSettings.Female
    end
end

local function hasMovementInput()
    for i = 1, #controls do
        if IsControlPressed(0, controls[i]) then
            return true
        end
    end

    return false
end

local function stopIdle(ped)
    if currentAnimation and IsEntityPlayingAnim(ped, currentAnimation.Dict, currentAnimation.Anim, 3) then
        ClearPedSecondaryTask(ped)
    end

    currentAnimation = nil
end

CreateThread(function()
    while true do
        local ped = cache.ped
        local animation = getAnimation(ped)
        local moved = hasMovementInput()

        if moved then
            lastInput = GetGameTimer()
            stopIdle(ped)
        elseif animation and not IsEntityDead(ped) and not IsPedInAnyVehicle(ped, false) then
            if GetGameTimer() - lastInput >= idleDelay then
                local changed = not currentAnimation
                    or currentAnimation.Dict ~= animation.Dict
                    or currentAnimation.Anim ~= animation.Anim

                if changed and lib.requestAnimDict(animation.Dict, 500) then
                    TaskPlayAnim(ped, animation.Dict, animation.Anim, 8.0, -8.0, -1, animation.Flag, 0.0, false, false, false)
                    currentAnimation = animation
                elseif not changed and not IsEntityPlayingAnim(ped, animation.Dict, animation.Anim, 3) then
                    TaskPlayAnim(ped, animation.Dict, animation.Anim, 8.0, -8.0, -1, animation.Flag, 0.0, false, false, false)
                end
            end
        else
            stopIdle(ped)
        end

        Wait(moved and 100 or 500)
    end
end)
