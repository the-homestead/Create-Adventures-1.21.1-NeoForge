// priority: 0
"use strict";


const ImmersiveAircraft_removeRecipes = (event) => {
    event.remove({ output: 'immersive_aircraft:propeller' })
    event.remove({ output: 'immersive_aircraft:boiler' })
    event.remove({ output: 'immersive_aircraft:sail' })
    event.remove({ output: 'immersive_aircraft:engine' })
}

const ImmersiveAircraft_registerRecipes = (event) => {
    event.recipes.createMechanicalCrafting('immersive_aircraft:propeller', [
        'IIII   ',
        '   I   ',
        '  IPI  ',
        '   I   ',
        '   IIII'
    ], {
        P: '#minecraft:planks',
        I: '#c:ingots/iron'
    }).id('hmstd:create/mechanical_crafting/immersive_aircraft/propeller')

    event.recipes.createMechanicalCrafting('immersive_aircraft:boiler', [
        'CCCCCCC',
        'C  F  C',
        'C  F  C',
        'C  F  C',
        'CCCCCCC'
    ], {
        F: 'minecraft:furnace',
        C: '#c:ingots/copper'
    }).id('hmstd:create/mechanical_crafting/immersive_aircraft/boiler')

    event.recipes.createMechanicalCrafting('immersive_aircraft:sail', [
        'HHHHHHH',
        'HSHSHSH',
        'HSHSHSH',
        'HSHSHSH',
        'HHHHHHH'
    ], {
        S: 'minecraft:string',
        H: 'immersiveengineering:hemp_fabric'
    }).id('hmstd:create/mechanical_crafting/immersive_aircraft/sail')

    event.recipes.createMechanicalCrafting('immersive_aircraft:engine', [
        'IIIIIII',
        'IIPIPII',
        'IIPIPII',
        'IIFIFII',
        'PPPPPPP'
    ], {
        P: 'minecraft:cobblestone',
        I: '#c:ingots/iron',
        F: 'minecraft:furnace',
    }).id('hmstd:create/mechanical_crafting/immersive_aircraft/engine')
    
    event.recipes.createMechanicalCrafting('immersive_aircraft:hull', [
        'LLLLLLL',
        'LIIIIIL',
        'LPPPPPL',
        'LIIIIIL',
        'LLLLLLL'
    ], {
        P: 'minecraft:cobblestone',
        I: '#c:ingots/iron',
        L: '#minecraft:logs'
    }).id('hmstd:create/mechanical_crafting/immersive_aircraft/hull')
}
