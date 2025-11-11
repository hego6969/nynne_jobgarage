local Tunnel = module("vrp", "lib/Tunnel")
local Proxy = module("vrp", "lib/Proxy")
vRP = Proxy.getInterface("vRP")
vRPclient = Tunnel.getInterface("vRP","nynne_jobgarage")


RegisterNetEvent('nynne_jobgarage:checkPerms')
AddEventHandler('nynne_jobgarage:checkPerms', function(jobName)
    local user_id = vRP.getUserId({source})
    local garage = config.jobGarages[jobName]

    if not garage then return end
    if user_id then
        local allowed = false
        for _, job in pairs(garage.jobsAllowed or {}) do
            if vRP.hasPermission({user_id, job}) then
                allowed = true
                break
            end
        end

        if allowed then
            TriggerClientEvent('nynne_jobgarage:openMenu', source, jobName, garage.vehicles)
        else
            TriggerClientEvent("pNotify:SendNotification", source,{
                text = "Du har ikke adgang.",
                type = "error", 
                queue = "global",
                timeout = 12000,
                layout = "centerRight"
            })
        end
    end
end)
