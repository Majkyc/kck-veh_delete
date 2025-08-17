
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1800000) -- 30 minut
        TriggerClientEvent('chat:addMessage', -1, {
            args = {"[SERVER]", "Opuštěná vozidla budou odstraněna za 1 minutu!"}
        })
        Citizen.Wait(60000)
        local count = 0
        for vehicle in EnumerateVehicles() do
            if GetPedInVehicleSeat(vehicle, -1) == 0 then
                DeleteEntity(vehicle)
                count = count + 1
            end
        end
        print("Odstraněno "..count.." vozidel.")
    end
end)

-- Enumerator funkce
function EnumerateEntities(initFunc, moveFunc, disposeFunc)
    return coroutine.wrap(function()
        local iter, id = initFunc()
        if id == 0 then
            disposeFunc(iter)
            return
        end

        local enum = {handle = iter, destructor = disposeFunc}
        setmetatable(enum, enum)
        local next = true
        repeat
            coroutine.yield(id)
            next, id = moveFunc(iter)
        until not next
        enum.destructor, enum.handle = nil, nil
        disposeFunc(iter)
    end)
end

function EnumerateVehicles()
    return EnumerateEntities(FindFirstVehicle, FindNextVehicle, EndFindVehicle)
end
