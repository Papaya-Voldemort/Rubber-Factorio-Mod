-- rubber/items.lua

local rubber = {
    type = "item",
    name = "rubber",
    icon = "__rubber__/graphics/icons/rubber.png",
    icon_size = 64,
    subgroup = "raw-material",
    order = "b[rubber]",
    stack_size = 100,
    drop_sound = {
      filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
      volume = 0.65,
      speed = 0.7,
    },
    inventory_move_sound = {
      filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
      volume = 0.65,
      speed = 0.7,
    },
    pick_sound = {
      filename = "__base__/sound/item/wire-inventory-move.ogg",
      volume = 0.7,
      speed = 0.6,
    },
}

local rubber_tread = {
    type =  "item",
    name = "rubber-tread",
    icon = "__rubber__/graphics/icons/rubber-tread.png",
    icon_size = 64,
    subgroup = "raw-material",
    order = "b[rubber]",
    stack_size = 50,
    drop_sound = {
        filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
        volume = 0.65,
        speed = 0.7,
    },
    inventory_move_sound = {
        filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
        volume = 0.65,
        speed = 0.7,
    },
    pick_sound = {
        filename = "__base__/sound/item/wire-inventory-move.ogg",
        volume = 0.7,
        speed = 0.6,
    },
}

local strengthened_rubber = {
    type = "item",
    name = "strengthened-rubber",
    icon = "__rubber__/graphics/icons/strengthened-rubber.png",
    icon_size = 64,
    subgroup = "raw-material",
    order = "b[rubber]",
    stack_size = 100,
    drop_sound = {
      filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
      volume = 0.65,
      speed = 0.7,
    },
    inventory_move_sound = {
      filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
      volume = 0.65,
      speed = 0.7,
    },
    pick_sound = {
      filename = "__base__/sound/item/wire-inventory-move.ogg",
      volume = 0.7,
      speed = 0.6,
    },}

local advanced_rubber_tread = {
    type =  "item",
    name = "advanced-rubber-tread",
    icon = "__rubber__/graphics/icons/advanced-rubber-tread.png",
    icon_size = 64,
    subgroup = "raw-material",
    order = "b[rubber]",
    stack_size = 50,
    drop_sound = {
        filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
        volume = 0.65,
        speed = 0.7,
    },
    inventory_move_sound = {
        filename = "__base__/sound/item/low-density-inventory-pickup.ogg",
        volume = 0.65,
        speed = 0.7,
    },
    pick_sound = {
        filename = "__base__/sound/item/wire-inventory-move.ogg",
        volume = 0.7,
        speed = 0.6,
    },
}
local tire_item = {
    type = "item",
    name = "rubber-tire",
    icon = "__rubber__/graphics/icons/rubber-tire.png",
    icon_size = 64,
    placed_as_equipment_result = "rubber-tire",
    subgroup = "equipment",
    order = "b[rubber]",
    stack_size = 20,
    default_request_amount = 10
}

data:extend({
    rubber,
    rubber_tread,
    advanced_rubber_tread,
    strengthened_rubber,
    --tire_item
})