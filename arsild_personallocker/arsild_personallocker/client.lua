
CreateThread(function()
    for _, locker in pairs(Config.Lockers) do
        exports.ox_target:addBoxZone({
            coords = locker.coords,
            size = locker.size,
            rotation = locker.rotation,
            options = {
                {
                    label = 'Open Personal Locker',
                    icon = 'fa-user-lock',
                    onSelect = function()
                        TriggerServerEvent('arsild_locker:open')
                    end
                },
                {
                    label = 'Upgrade Locker',
                    icon = 'fa-arrow-up',
                    onSelect = function()
                        lib.registerContext({
                            id = 'locker_upgrade',
                            title = 'Upgrade Locker',
                            options = {
                                {
                                    title = 'Upgrade Slots',
                                    onSelect = function()
                                        TriggerServerEvent('arsild_locker:upgrade', 'slots')
                                    end
                                },
                                {
                                    title = 'Upgrade Weight',
                                    onSelect = function()
                                        TriggerServerEvent('arsild_locker:upgrade', 'weight')
                                    end
                                }
                            }
                        })
                        lib.showContext('locker_upgrade')
                    end
                }
            }
        })
    end
end)
