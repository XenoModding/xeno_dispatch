ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local function sendDispatchToJob(job, title, message, x, y, z, sender)
    local players = ESX.GetPlayers()
    for _, id in ipairs(players) do
        local xPlayer = ESX.GetPlayerFromId(id)
        if xPlayer and xPlayer.job and xPlayer.job.name == job then
            TriggerClientEvent('ed:clientNotify', id, title, message, x, y, z, sender)
        end
    end
end

RegisterCommand('dispatch', function(source, args)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end
    if #args < 2 then
        TriggerClientEvent('chat:addMessage', source, { args = { Config.ChatPrefix, 'Benutzung: /dispatch <job> <Nachricht>' } })
        return
    end

    local job = args[1]
    local msg = table.concat(args, ' ', 2)
    local coords = GetEntityCoords(GetPlayerPed(source))

    sendDispatchToJob(job, ('Notruf von %s'):format(xPlayer.getName()), msg, coords.x, coords.y, coords.z, xPlayer.getName())
end, false)

RegisterNetEvent('ed:serverSend')
AddEventHandler('ed:serverSend', function(job, message)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return end
    local coords = GetEntityCoords(GetPlayerPed(source))
    sendDispatchToJob(job, ('Notruf von %s'):format(xPlayer.getName()), message, coords.x, coords.y, coords.z, xPlayer.getName())
end)
