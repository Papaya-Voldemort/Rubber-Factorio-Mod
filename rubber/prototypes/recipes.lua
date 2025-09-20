-- recipes.lua

local rubber_recipe =  {
    type = "recipe",
    name = "rubber",
    icon = "__rubber__/graphics/icons/rubber.png",
    category = "bob-greenhouse",
    energy_required = 3,
    enabled = false,
    ingredients = {
        { type = "fluid", name = "water", amount = 10 },
        { type = "item", name = "bob-seedling", amount = 1 },
        { type = "item", name = "wood", amount = 2 },
    },
    results = { { type = "item", name = "rubber", amount = 3 } },
    allow_productivity = true,
}

local rubber_belt_recipe = {
    type = "recipe",
    name = "rubber-belt",
    icon = "__rubber__/graphics/icons/rubber.png",
    category = "crafting",
    energy_required = 5,
    enabled = false,
    ingredients = {
        { type = "item", name = "rubber", amount = 6 },
        { type = "item", name = "stone", amount = 3 },
    },
    results = { { type = "item", name = "rubber-belt", amount = 1}},
    allow_productivity = true,
}

data:extend({
    rubber_recipe,
    rubber_belt_recipe
})