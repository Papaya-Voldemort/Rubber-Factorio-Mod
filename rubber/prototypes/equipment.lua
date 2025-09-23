-- rubber/equipment.lua
-- Unused equipment prototype for rubber tires

local tire = {
    type = "movement-bonus-equipment",
    name = "rubber-tire",
    take_result = "rubber-tire",
    sprite = {
        filename = "__rubber__/graphics/equipment/rubber-tire.png",
        width = 64,
        height = 64,
        priority = "medium"
    },
    shape = {
        width = 2,
        height = 2,
        type = "full"
    },
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        buffer_capacity = "200kJ",
        input_flow_limit = "200kW"
    },
    energy_consumption = "200kW",
    movement_bonus = 0.3,
    categories = {"armor"}
}

data:extend({ tire })
