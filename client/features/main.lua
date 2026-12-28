local config = lib.load('config.main')

local function applyPlayerSettings()
    local playerId = cache.playerId

    if config.EnableCustomAbilities then
        StatSetInt('MP0_SHOOTING_ABILITY', config.Abilities.Shooting, true)
        StatSetInt('MP0_STAMINA', config.Abilities.Stamina, true)
        StatSetInt('MP0_LUNG_CAPACITY', config.Abilities.LungCapacity, true)
        StatSetInt('MP0_STEALTH_ABILITY', config.Abilities.Stealth, true)
    end

    if config.EnableCustomMovement then
        SetRunSprintMultiplierForPlayer(playerId, config.MovementSettings.SprintMultiplier)
    end

    if config.DisableDispatchComponents then
        for service = 1, 12 do
            EnableDispatchService(service, false)
        end
    end

    if config.DisableHudComponents then
        for component, enabled in pairs(config.HudComponents) do
            if enabled then
                SetHudComponentPosition(component, 999999.0, 999999.0)
            end
        end
    end

    if config.AdjustPopulationBudgets then
        SetPedPopulationBudget(config.Budgets.PedPopulation)
        SetVehiclePopulationBudget(config.Budgets.VehiclePopulation)
        SetNumberOfParkedVehicles(config.Budgets.ParkedPopulation)
    end

    if config.CalmAI then
        for i = 1, #config.Relationships do
            SetRelationshipBetweenGroups(1, config.Relationships[i], `PLAYER`)
        end
    end

    if config.DisableWantedLevel then
        SetMaxWantedLevel(0)
    end

    SetRandomBoats(not config.ClearBoats)
    SetRandomTrains(not config.ClearTrains)
    SetGarbageTrucks(not config.ClearGarbageTrucks)
    SetCreateRandomCops(not config.ClearCops)
    SetCreateRandomCopsNotOnScenarios(not config.ClearCops)
    SetCreateRandomCopsOnScenarios(not config.ClearCops)
    DisableIdleCamera(config.DisableIdleCamera)
    DisableVehicleDistantlights(config.DisableVehicleDistantlights)
end

local function applyWorldSettings()
    if config.DisableScenarios then
        for i = 1, #config.Scenarios.Groups do
            SetScenarioGroupEnabled(config.Scenarios.Groups[i], false)
        end

        for i = 1, #config.Scenarios.Types do
            SetScenarioTypeEnabled(config.Scenarios.Types[i], false)
        end
    end

    if config.SuppressCarModels then
        for i = 1, #config.SuppressedCarModels do
            SetVehicleModelIsSuppressed(config.SuppressedCarModels[i], true)
        end
    end
end

local function disableNpcWeaponDrops()
    if not config.DisableNPCWeaponDrops then
        return
    end

    local handle, ped = FindFirstPed()
    if handle == -1 then
        return
    end

    local success

    repeat
        if DoesEntityExist(ped) and not IsPedAPlayer(ped) then
            SetPedDropsWeaponsWhenDead(ped, false)
        end

        success, ped = FindNextPed(handle)
    until not success

    EndFindPed(handle)
end

CreateThread(function()
    applyPlayerSettings()
    applyWorldSettings()

    local nextPedScan = 0

    while true do
        local ped = cache.ped

        if config.EnableCustomMovement then
            SetPedMoveRateOverride(ped, config.MovementSettings.MoveRate)
        end

        if config.DisableGTARadio and IsPedInAnyVehicle(ped, false) then
            SetVehicleRadioEnabled(GetVehiclePedIsIn(ped, false), false)
        end

        if config.DisablePedLosingProps then
            SetPedCanLosePropsOnDamage(ped, false, 0)
        end

        local now = GetGameTimer()
        if now >= nextPedScan then
            disableNpcWeaponDrops()
            nextPedScan = now + (config.PedScanInterval or 15000)
        end

        Wait(config.WorldUpdateInterval or 1000)
    end
end)
