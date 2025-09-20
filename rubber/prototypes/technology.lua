-- technology.lua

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

data:extend({
    rubber_tech
})