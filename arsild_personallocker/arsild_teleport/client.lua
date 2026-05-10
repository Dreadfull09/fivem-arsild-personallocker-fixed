CreateThread(function()
    while type(Config.Teleports) ~= 'table' do
        Wait(500)
    end

    for i, tp in ipairs(Config.Teleports) do
        exports.ox_target:addSphereZone({
            coords = tp.from,
            radius = tp.radius or 2.0,
            debug = false,
            options = {
                {
                    name = 'teleport_' .. i,
                    label = tp.label or 'Teleport',
                    icon = tp.icon or 'fa-solid fa-location-arrow',
                    onSelect = function()
                        DoScreenFadeOut(500)
                        Wait(600)

                        SetEntityCoords(
                            PlayerPedId(),
                            tp.to.x,
                            tp.to.y,
                            tp.to.z,
                            false,
                            false,
                            false,
                            true
                        )

                        DoScreenFadeIn(500)
                    end
                }
            }
        })
    end
end)
