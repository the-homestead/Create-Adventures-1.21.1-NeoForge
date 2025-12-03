// priority: 1
let wrenchables = [
    "minecraft:dispenser",
    "minecraft:dropper",
    "minecraft:observer",
    "minecraft:cauldron",
    "minecraft:barrel",
    "minecraft:chest",
    "minecraft:trapped_chest",
    "minecraft:ender_chest",
    "minecraft:shulker_box",
    "minecraft:barrel",
    "minecraft:loom",
    "minecraft:cartography_table",
    "minecraft:smithing_table",
    "minecraft:grindstone",
    "minecraft:lectern",
    "minecraft:stonecutter",
    "minecraft:campfire",
    "minecraft:blast_furnace",
    "minecraft:smoker",
    "minecraft:brewing_stand",
    "minecraft:beacon",
    "minecraft:anvil",
    "minecraft:chipped_anvil",
    "minecraft:damaged_anvil",
    "minecraft:bell",
    "ae2:energy_cell",
    "ae2:fluix_smart_cable",
    "ae2:toggle_bus",
    "ae2:inverted_toggle_bus",
    "ae2:terminal",
    "ae2:storage_bus",
    "ae2:storage_monitor",
    "ae2:quartz_fiber",
    "supplementaries:turn_table",
];


ServerEvents.tags("block", (event) => {
    wrenchables.forEach((block) => {
        event.add("create:wrench_pickup", block);
    });
});


BlockEvents.broken((event) => {
    if (event.player.getMainHandItem().id === 'create:wrench' && !event.player.creative) {
        event.block.getDrops(event.player, event.item).forEach((item) => {
            event.player.give(item);
        });
        event.block.set('minecraft:air')
        event.cancel();
    }
});