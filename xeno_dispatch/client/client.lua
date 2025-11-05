ESX = nil
local blips = {}

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

RegisterNetEvent('ed:clientNotify')
AddEventHandler('ed:clientNotify', function(title, message, x, y, z, sender)
    if Config.Notify then
        ESX.ShowNotification(('[Dispatch] %s: %s'):format(title, message))
    else
        TriggerEvent('chat:addMessage', { args = { Config.ChatPrefix, ('%s — %s'):format(title, message) } })
    end

    local blip = AddBlipForCoord(x, y, z)
    SetBlipSprite(blip, Config.Blip.sprite)
    SetBlipScale(blip, Config.Blip.scale)
    SetBlipColour(blip, Config.Blip.color)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentSubstringPlayerName('Dispatch: ' .. sender)
    EndTextCommandSetBlipName(blip)

    table.insert(blips, blip)
    PlaySound(-1, 'TIMER_STOP', 'HUD_MINI_GAME_SOUNDSET', 0, 0, 1)

    Citizen.Wait((Config.BlipDuration or 60) * 1000)
    if blip then RemoveBlip(blip) end
end)

-- NUI Callbacks (Senden & Schließen)
RegisterNUICallback('send', function(data, cb)
    TriggerServerEvent('ed:serverSend', data.job, data.message)
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    cb('ok')
end)

RegisterNUICallback('close', function(_, cb)
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    cb('ok')
end)

RegisterCommand('open911', function()
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open' })
end)
