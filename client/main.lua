ESX = nil
local scoreboardOpen = false

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

-- Main loop for handling input and updating scoreboard
local isUpdating = false

-- Function to update players
function updatePlayers()
    if scoreboardOpen and not isUpdating then
        isUpdating = true
        TriggerServerEvent('esx_scoreboard:getPlayers')
        Citizen.Wait(5000) -- Wait 5 seconds before next update
        isUpdating = false
    end
end

-- Main loop for handling input
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1)

        if IsControlJustPressed(0, 212) then
            if not scoreboardOpen then
                scoreboardOpen = true
                SendNUIMessage({ type = "ui", status = true })
                TriggerServerEvent('esx_scoreboard:getPlayers') -- Initial fetch
                Citizen.CreateThread(updatePlayers) -- Start update loop
            else
                scoreboardOpen = false
                SendNUIMessage({ type = "ui", status = false })
            end
        end
    end
end)

-- Event handler for receiving player data from the server
-- Event handler for receiving all data from the server
RegisterNetEvent('esx_scoreboard:updateData')
AddEventHandler('esx_scoreboard:updateData', function(data)
    -- Forward the data to the NUI
    SendNUIMessage({
        type = "updateData",
        players = data.players,
        factions = data.factions
    })
end)
