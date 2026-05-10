
local ESX = exports.es_extended:getSharedObject()
local registeredStashes = {}

CreateThread(function()
    while not exports.oxmysql do
        Wait(100)
    end

    exports.oxmysql:execute([[
        CREATE TABLE IF NOT EXISTS arsild_personallocker (
            identifier VARCHAR(64) PRIMARY KEY,
            slots INT NOT NULL,
            weight INT NOT NULL
        )
    ]])
end)

local function getCharIdentifier(src)
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return nil end
    return xPlayer.identifier
end

local function loadLocker(identifier)
    local result = exports.oxmysql:executeSync(
        'SELECT slots, weight FROM arsild_personallocker WHERE identifier = ?',
        { identifier }
    )

    if not result or not result[1] then
        exports.oxmysql:executeSync(
            'INSERT INTO arsild_personallocker (identifier, slots, weight) VALUES (?, ?, ?)',
            { identifier, Config.BaseSlots, Config.BaseWeight }
        )
        return { slots = Config.BaseSlots, weight = Config.BaseWeight }
    end

    return result[1]
end

RegisterNetEvent('arsild_locker:open', function()
    local src = source
    local identifier = getCharIdentifier(src)
    if not identifier then return end

    local locker = loadLocker(identifier)
    local stashId = 'personal_locker_' .. identifier

    if not registeredStashes[stashId] then
        exports.ox_inventory:RegisterStash(
            stashId,
            'Personal Locker',
            locker.slots,
            locker.weight,
            identifier
        )
        registeredStashes[stashId] = true
    end

    TriggerClientEvent('ox_inventory:openInventory', src, 'stash', stashId)
end)

RegisterNetEvent('arsild_locker:upgrade', function(kind)
    local src = source
    local identifier = getCharIdentifier(src)
    if not identifier then return end

    local locker = loadLocker(identifier)
    local price, add

    if kind == 'slots' then
        if locker.slots >= Config.MaxSlots then
            TriggerClientEvent('ox_lib:notify', src, { description='Slots maxed', type='error' })
            return
        end
        price = Config.Upgrade.slots.price
        add = Config.Upgrade.slots.add
        locker.slots = math.min(locker.slots + add, Config.MaxSlots)
    elseif kind == 'weight' then
        if locker.weight >= Config.MaxWeight then
            TriggerClientEvent('ox_lib:notify', src, { description='Weight maxed', type='error' })
            return
        end
        price = Config.Upgrade.weight.price
        add = Config.Upgrade.weight.add
        locker.weight = math.min(locker.weight + add, Config.MaxWeight)
    end

    if exports.ox_inventory:GetItemCount(src, 'money') < price then
        TriggerClientEvent('ox_lib:notify', src, { description='Not enough money', type='error' })
        return
    end

    exports.ox_inventory:RemoveItem(src, 'money', price)

    exports.oxmysql:executeSync(
        'UPDATE arsild_personallocker SET slots = ?, weight = ? WHERE identifier = ?',
        { locker.slots, locker.weight, identifier }
    )

    registeredStashes['personal_locker_' .. identifier] = nil

    TriggerClientEvent('ox_lib:notify', src, { description='Locker upgraded', type='success' })
end)
