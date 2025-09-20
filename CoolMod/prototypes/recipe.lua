data:extend({
    {
        type = "recipe",
        name = "hot-cocoa",
        group = "intermediate-products",
        subgroup = "intermediate-product",
        enabled = false,
        energy_required = 5,
        ingredients = {
            {type = "item", name = "crude-oil-barrel", amount = 1}
        },
        results = {
            {type = "item", name = "hot-cocoa", amount = 1},
            {type = "item", name = "barrel", amount = 1}
        },
        icon = "__CoolMod__/graphics/icons/hot-cocoa.png",
        icon_size = 64
    },
    {
        type = "recipe",
        name = "gold-fish",
        group = "intermediate-products",
        subgroup = "intermediate-product",
        enabled = false,
        energy_required = 3,
        ingredients = {
            {type = "item", name = "raw-fish", amount = 1}
        },
        results = {
            {type = "item", name = "gold-fish", amount = 5},
        },
        icon = "__CoolMod__/graphics/icons/gold-fish.png",
        icon_size = 64
    },
    {
        type = "recipe",
        name = "cocoa-brewer",
        enabled = true,
        ingredients = {
            {"iron-plate", 10},
            {"electronic-circuit", 5}
        },
        result = "cocoa-brewer"
    }
})
