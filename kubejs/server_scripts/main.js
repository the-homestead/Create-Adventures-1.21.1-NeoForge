// priority: 1
"use strict";

// Visit the wiki for more info - https://kubejs.com/
console.info('Hello, World! (Loaded server example script)')

ServerEvents.recipes(event => {
    event.recipes.createFilling('create:blaze_cake', [
        'create:blaze_cake_base',
        Fluid.of('minecraft:lava', 20000)
    ]).id('hmstd:create/filling/create/blaze_cake')

    ImmersiveAircraft_removeRecipes(event)
    AE2_removeRecipes(event)
    RR_removeItems(event)

    ImmersiveAircraft_registerRecipes(event)
})

