-- items.lua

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

local rubber_belt = {
    type =  "item",
    name = "rubber-belt",
    icon = "__rubber__/graphics/icons/rubber-belt.png",
    icon_size = "64",
    subgroup = "intermediate-products",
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

data:extend({
    rubber,
    rubber_belt
})