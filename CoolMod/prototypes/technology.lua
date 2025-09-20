data:extend({
    {
        type = "technology",
        name = "hot-cocoa-tech",
        icon = "__CoolMod__/graphics/icons/hot-cocoa.png",
        icon_size = 64,
        prerequisites = {"fluid-handling"}, -- requires oil processing tech
        effects = {
            {
                type = "unlock-recipe",
                recipe = "hot-cocoa"
            }
        },
        unit = {
            count = 50,
            ingredients = {
                {"automation-science-pack", 1},
                {"logistic-science-pack", 1}
            },
            time = 15
        },
        order = "c-a"
    },
    {
        type = "technology",
        name = "gold-fish-tech",
        icon = "__CoolMod__/graphics/icons/gold-fish.png",
        icon_size = 64,
        effects = {
            {
                type = "unlock-recipe",
                recipe = "gold-fish"
            }
        },
        unit = {
            count = 25,
            ingredients = {
                {"automation-science-pack", 1}
            },
            time = 10
        },
        order = "c-a"
    }
})
