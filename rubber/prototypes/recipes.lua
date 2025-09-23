-- rubber/recipes.lua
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

local rubber_tread_recipe = {
    type = "recipe",
    name = "rubber-tread",
    icon = "__rubber__/graphics/icons/rubber-tread.png",
    category = "crafting",
    energy_required = 5,
    enabled = false,
    ingredients = {
        { type = "item", name = "rubber", amount = 6 },
        { type = "item", name = "stone", amount = 3 },
    },
    results = { { type = "item", name = "rubber-tread", amount = 1}},
    allow_productivity = true,
}

local strengthened_rubber_recipe = {
    type = "recipe",
    name = "strengthened-rubber",
    icon = "__rubber__/graphics/icons/strengthened-rubber.png",
    category = "chemistry",
    energy_required = 6,
    enabled = false,
    ingredients = {
        { type = "item", name = "plastic-bar", amount = 1 },
        { type = "fluid", name = "petroleum-gas", amount = 20 },
        { type = "fluid", name = "sulfuric-acid", amount = 5 },
    },
    results = { { type = "item", name = "strengthened-rubber", amount = 3} },
    allow_productivity = true,
}

local advanced_rubber_tread_recipe = {
    type = "recipe",
    name = "advanced-rubber-tread",
    icon = "__rubber__/graphics/icons/advanced-rubber-tread.png",
    category = "crafting",
    energy_required = 8,
    enabled = false,
    ingredients = {
        { type = "item", name = "strengthened-rubber", amount = 5 },
        { type = "item", name = "stone", amount = 2 },
        { type = "item", name = "iron-plate", amount = 4 },
    },
    results = { { type = "item", name = "advanced-rubber-tread", amount = 1}},
    allow_productivity = true,
}

local enhanced_rubber_recipe = {
    type = "recipe",
    name = "enhanced-rubber",
    icon = "__rubber__/graphics/icons/strengthened-rubber.png",
    category = "chemistry",
    energy_required = 6,
    enabled = false,
    ingredients = {
        { type = "item", name = "rubber", amount = 1 },
        { type = "fluid", name = "petroleum-gas", amount = 5 },
        { type = "fluid", name = "sulfuric-acid", amount = 5 },
    },
    results = { { type = "item", name = "strengthened-rubber", amount = 3} },
    allow_productivity = true,
}

local tire_recipe = {
    type = "recipe",
    name = "rubber-tire",
    icon = "__rubber__/graphics/icons/rubber-tire.png",
    category = "crafting",
    energy_required = 15,
    enabled = false,
    ingredients = {
        --{ type = "item", name = "advanced-rubber-tread", amount = 4 },
        --{ type = "item", name = "strengthened-rubber", amount = 2 },
        --{ type = "item", name = "steel-plate", amount = 5 }
        { type = "item", name = "wood", amount = 2 },
    },
    results = { { type = "item", name = "rubber-tire", amount = 1 } },
    allow_productivity = true,
}

data:extend({
    rubber_recipe,
    rubber_tread_recipe,
    strengthened_rubber_recipe,
    advanced_rubber_tread_recipe,
    enhanced_rubber_recipe,
    --tire_recipe
})