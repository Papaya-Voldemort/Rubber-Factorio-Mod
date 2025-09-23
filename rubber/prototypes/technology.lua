-- rubber/technology.lua

local rubber_tech = {
    type = "technology",
    name = "rubber-processing",
    icon = "__rubber__/graphics/technology/rubber-processing.png",
    icon_size = 64,
    prerequisites = {
        "bob-greenhouse",
    },
    effects = {
        {
            type = "unlock-recipe",
            recipe = "rubber",
        },
        {
            type = "unlock-recipe",
            recipe = "rubber-tread",
        },
        --{
        --    type = "unlock-recipe",
        --    recipe = "rubber-tire",
        --},
    },
    unit = {
        count = 25,
        ingredients = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
        },
        time = 15,
    },
    order = "g-a-a",
}

local advanced_rubber_tech = {
    type = "technology",
    name = "advanced-rubber-processing",
    icon = "__rubber__/graphics/technology/advanced-rubber-processing.png",
    icon_size = 64,
    prerequisites = {
        "rubber-processing",
        "advanced-material-processing",
    },
    effects = {
        {
            type = "unlock-recipe",
            recipe = "advanced-rubber-tread",
        },
        {
            type = "unlock-recipe",
            recipe = "strengthened-rubber",
        },
        {
            type = "unlock-recipe",
            recipe = "enhanced-rubber",
        },
        --{
        --    type = "unlock-recipe",
        --    recipe = "rubber-tire",
        --},
    },
    unit = {
        count = 50,
        ingredients = {
            { "automation-science-pack", 1 },
            { "logistic-science-pack", 1 },
            { "chemical-science-pack", 1 },
        },
        time = 30,
    },
    order = "g-a-b",
}

data:extend({
    rubber_tech,
    advanced_rubber_tech,
})