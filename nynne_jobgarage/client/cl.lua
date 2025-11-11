local CurrentJob = nil

RegisterNetEvent('nynne_jobgarage:openMenu')
AddEventHandler('nynne_jobgarage:openMenu', function(jobName, vehicles)
    CurrentJob = jobName
    local options = {}

    for _, vehicle in ipairs(vehicles) do
        table.insert(options, {
            title = vehicle.label,
            icon = 'car',
            onSelect = function()
                TriggerEvent('nynne_jobgarage:spawnVehicle', vehicle.model)
            end
        })
    end

    lib.registerContext({
        id = 'job_garage_menu',
        title = jobName.." Garage",
        options = options
    })
    lib.showContext('job_garage_menu')
end)

RegisterNetEvent('nynne_jobgarage:spawnVehicle')
AddEventHandler('nynne_jobgarage:spawnVehicle', function(vehicleName)
    if not CurrentJob then return end
    local garage = config.jobGarages[CurrentJob]
    if not garage then return end

    local player = PlayerPedId()
    local spawn = garage.spawn

    local vehiclehash = GetHashKey(vehicleName)
    RequestModel(vehiclehash)
    while not HasModelLoaded(vehiclehash) do
        Citizen.Wait(100)
    end

    local veh = CreateVehicle(vehiclehash, spawn.x, spawn.y, spawn.z, spawn.w, true, false)
    TaskWarpPedIntoVehicle(player, veh, -1)
    local plate = "JOB"..math.random(100,999)
    SetVehicleNumberPlateText(veh, plate)
end)

RegisterNetEvent('nynne_jobgarage:parkVehicle')
AddEventHandler('nynne_jobgarage:parkVehicle', function()
    if not CurrentJob then return end
    local garage = config.jobGarages[CurrentJob]
    if not garage then return end

    local player = PlayerPedId()
    local veh = GetVehiclePedIsIn(player, false)
    if veh == 0 then
        TriggerEvent("pNotify:SendNotification",{text="Ingen køretøj i nærheden!", type="error"})
        return
    end

    local park = garage.park
    SetEntityCoords(veh, park.x, park.y, park.z)
    SetEntityHeading(veh, 0)
    SetVehicleEngineOn(veh, false, false, true)
    TaskLeaveVehicle(player, veh, 0)
end)

for jobName, garage in pairs(config.jobGarages) do
    exports.ox_target:addBoxZone({
        coords = garage.menu,
        size = vec3(2,2,2),
        rotation = 45,
        options = {
            {
                name = 'garage_'..jobName,
                icon = 'fa-solid fa-car',
                label = jobName.." Garage",
                onSelect = function()
                    TriggerServerEvent('nynne_jobgarage:checkPerms', jobName)
                end
            }
        }
    })
end

for jobName, garage in pairs(config.jobGarages) do
    exports.ox_target:addBoxZone({
        coords = garage.park,
        size = vec3(3,3,2),
        rotation = 45,
        options = {
            {
                name = 'park_'..jobName,
                icon = 'fa-solid fa-square-parking',
                label = "Parkér køretøj",
                onSelect = function()
                    local player = PlayerPedId()
                    local veh = GetVehiclePedIsIn(player, true)
                    if veh == 0 then
                        TriggerEvent("pNotify:SendNotification",{text="Ingen køretøj i nærheden!", type="error"})
                        return
                    end
                    local parkPos = garage.park
                    SetEntityCoords(veh, parkPos.x, parkPos.y, parkPos.z)
                    SetEntityHeading(veh, parkPos.w)
                    
                    TaskLeaveVehicle(player, veh, 0)
                    Citizen.Wait(500)
                    DeleteVehicle(veh)

                    TriggerEvent("pNotify:SendNotification",{text="Køretøjet er parkeret og slettet!", type="success"})
                end
            }
        }
    })
end