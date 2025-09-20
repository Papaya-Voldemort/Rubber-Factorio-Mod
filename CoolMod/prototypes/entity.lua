data:extend({
    {
        type = "assembling-machine",
        name = "cocoa-brewer",
        icon = "__base__/graphics/icons/assembling-machine-1.png",
        icon_size = 64,

        flags = {"placeable-neutral", "placeable-player", "player-creation"},
        minable = {mining_time = 0.5, result = "cocoa-brewer"},
        max_health = 300,
        corpse = "medium-remnants",
        dying_explosion = "medium-explosion",

        collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
        selection_box = {{-1.5, -1.5}, {1.5, 1.5}},

        crafting_categories = {"crafting"},
        crafting_speed = 1.0,
        energy_source =
        {
            type = "electric",
            usage_priority = "secondary-input",
            emissions_per_minute = { pollution = 1 }
        },
        energy_usage = "150kW",

        animation =
        {
            layers =
            {
                {
                    filename = "__base__/graphics/entity/assembling-machine-1/assembling-machine-1.png",
                    width = 108,
                    height = 114,
                    frame_count = 32,
                    line_length = 8,
                    shift = {0.4, -0.06},
                    scale = 0.9
                }
            }
        },

        working_sound =
        {
            sound = { filename = "__base__/sound/assembling-machine-t1-1.ogg", volume = 0.6 },
            apparent_volume = 1.5
        },

        vehicle_impact_sound = { filename = "__base__/sound/car-metal-impact.ogg", volume = 0.65 },

        module_specification = { module_slots = 2 },
        allowed_effects = {"consumption", "speed", "productivity", "pollution"}
    }
})
