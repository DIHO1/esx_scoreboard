ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

-- Event handler for fetching players
-- Event handler for fetching players and factions
RegisterServerEvent('esx_scoreboard:getPlayers')
AddEventHandler('esx_scoreboard:getPlayers', function()
    local players = {}
    local factions = {}
    local xPlayers = ESX.GetPlayers()

    -- Fetch player data
    for i=1, #xPlayers do
        local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
        if xPlayer then
            table.insert(players, {
                name = xPlayer.getName(),
                ping = GetPlayerPing(xPlayers[i])
            })
        end
    end

    -- Fetch faction data (requires esx_society)
    TriggerEvent('esx_society:getSocieties', function(societies)
        for k, v in pairs(societies) do
            local onlineCount = 0
            for i=1, #xPlayers do
                local xPlayer = ESX.GetPlayerFromId(xPlayers[i])
                if xPlayer.job.name == v.name then
                    onlineCount = onlineCount + 1
                end
            end
            table.insert(factions, {
                name = v.label,
                online = onlineCount
            })
        end
    end)

    -- Send all data back to the client
    TriggerClientEvent('esx_scoreboard:updateData', source, { players = players, factions = factions })
end)
