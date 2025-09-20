data:extend({
    {
        type = "capsule",
        name = "hot-cocoa",
        icon = "__CoolMod__/graphics/icons/hot-cocoa.png",
        icon_size = 64,
        subgroup = "cool-mod-items",
        order = "z[hot-cocoa]",
        stack_size = 10,
        capsule_action = {
            type = "use-on-self",
            attack_parameters = {
                type = "projectile",
                ammo_category = "capsule",
                cooldown = 30,
                range = 0,
                ammo_type = {
                    category = "capsule",
                    target_type = "position",
                    action = {
                        type = "direct",
                        action_delivery = {
                            type = "instant",
                            target_effects = {
                                { type = "damage", damage = { type = "physical", amount = 0 } }
                            }
                        }
                    }
                }
            }
        }
    },
    {
        type = "capsule",
        name = "gold-fish",
        icon = "__CoolMod__/graphics/icons/gold-fish.png",
        icon_size = 64,
        subgroup = "cool-mod-items",
        order = "z[gold-fish]",
        stack_size = 100,
        capsule_action = {
            type = "use-on-self",
            attack_parameters = {
                type = "projectile",
                ammo_category = "capsule",
                cooldown = 25,
                range = 0,
                ammo_type = {
                    category = "capsule",
                    target_type = "position",
                    action = {
                        type = "direct",
                        action_delivery = {
                            type = "instant",
                            target_effects = {
                                { type = "damage", damage = { type = "physical", amount = -150 } }
                            }
                        }
                    }
                }
            }
        }
    },
    {
        type = "item",
        name = "cocoa-brewer",
        icon = "__base__/graphics/icons/assembling-machine-1.png",
        icon_size = 64,
        subgroup = "production-machine",
        order = "b[assembling-machine-1]-z[cocoa-brewer]",
        place_result = "cocoa-brewer",
        stack_size = 50
    }
})
