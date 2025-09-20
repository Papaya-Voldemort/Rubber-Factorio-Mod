script.on_init(function()
    storage.cocoa_buffs = {}
end)

script.on_configuration_changed(function()
    -- Ensure storage table exists after updates/migrations
    storage.cocoa_buffs = storage.cocoa_buffs or {}
end)

local buff_duration_ticks = 60 * 60 * 5 -- 5 minutes at 60 ticks/sec
local buff_multiplier = 2.0

script.on_event(defines.events.on_player_used_capsule, function(event)
    local player = game.get_player(event.player_index)
    local item = event.item
    local item = event.item
    if item and item.name == "hot-cocoa" then
        player.character_running_speed_modifier = buff_multiplier
        storage.cocoa_buffs[player.index] = game.tick + buff_duration_ticks
        player.print("You feel energized from Hot Cocoa! (+200% speed for 5 min)")
    end
end)

script.on_event(defines.events.on_tick, function(event)
    for player_index, expiry in pairs(storage.cocoa_buffs) do
        if game.tick >= expiry then
            local player = game.get_player(player_index)
            if player and player.valid then
                player.character_running_speed_modifier = 0
                player.print("The Hot Cocoa effect has worn off...")
            end
            storage.cocoa_buffs[player_index] = nil
        end
    end
end)
