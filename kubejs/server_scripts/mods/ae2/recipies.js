// priority: 0
"use strict";

const AE2_removeRecipes = (event) => {
	event.remove({
		not: [
			{ id: 'ae2:transform/entangled_singularity_from_pearl' },
			{ id: 'ae2:network/parts/energy_acceptor' },
			{ id: 'ae2:network/blocks/energy_energy_acceptor_alt' },
			{ id: 'ae2:network/blocks/pattern_providers_interface_part' },
			{ id: 'ae2:network/blocks/pattern_providers_interface_alt' },
			{ id: 'ae2:network/blocks/interfaces_interface_part' },
			{ id: 'ae2:network/blocks/interfaces_interface_alt' },
			{ id: 'ae2:special/facade' },
		], mod: 'ae2'
	});

	event.remove({ output: 'ae2:fe_p2p_tunnel' })
    event.remove({ output: 'ae2:pattern_provider' })
    event.remove({ output: 'ae2:cable_pattern_provider' })
    
}

/**
 * Add stonecutting recipes for fluix smart cable from colored smart cables
 */
let coloredSmartCables = [
	"ae2:white_smart_cable",
	"ae2:orange_smart_cable",
	"ae2:magenta_smart_cable",
	"ae2:light_blue_smart_cable",
	"ae2:yellow_smart_cable",
	"ae2:lime_smart_cable",
	"ae2:pink_smart_cable",
	"ae2:gray_smart_cable",
	"ae2:light_gray_smart_cable",
	"ae2:cyan_smart_cable",
	"ae2:purple_smart_cable",
	"ae2:blue_smart_cable",
	"ae2:brown_smart_cable",
	"ae2:green_smart_cable",
	"ae2:red_smart_cable",
	"ae2:black_smart_cable",
];
addStonecutting('ae2:fluix_smart_cable', Ingredient.of(coloredSmartCables))

/**
 * Add stonecutting recipes for fluix dense cables from colored dense cables
 */
let coloredSmartDenseCables = [
	"ae2:white_smart_dense_cable",
	"ae2:orange_smart_dense_cable",
	"ae2:magenta_smart_dense_cable",
	"ae2:light_blue_smart_dense_cable",
	"ae2:yellow_smart_dense_cable",
	"ae2:lime_smart_dense_cable",
	"ae2:pink_smart_dense_cable",
	"ae2:gray_smart_dense_cable",
	"ae2:light_gray_smart_dense_cable",
	"ae2:cyan_smart_dense_cable",
	"ae2:purple_smart_dense_cable",
	"ae2:blue_smart_dense_cable",
	"ae2:brown_smart_dense_cable",
	"ae2:green_smart_dense_cable",
	"ae2:red_smart_dense_cable",
	"ae2:black_smart_dense_cable",
]
addStonecutting('ae2:fluix_smart_dense_cable', Ingredient.of(coloredSmartDenseCables))

/**
 * Add stonecutting recipes for fluix glass cables from colored glass cables
 */
let coloredFluixCables = [
	"ae2:white_glass_cable",
	"ae2:orange_glass_cable",
	"ae2:magenta_glass_cable",
	"ae2:light_blue_glass_cable",
	"ae2:yellow_glass_cable",
	"ae2:lime_glass_cable",
	"ae2:pink_glass_cable",
	"ae2:gray_glass_cable",
	"ae2:light_gray_glass_cable",
	"ae2:cyan_glass_cable",
	"ae2:purple_glass_cable",
	"ae2:blue_glass_cable",
	"ae2:brown_glass_cable",
	"ae2:green_glass_cable",
	"ae2:red_glass_cable",
	"ae2:black_glass_cable",
]
addStonecutting('ae2:fluix_glass_cable', Ingredient.of(coloredFluixCables))

/**
 * Add stonecutting recipes for fluix dense glass cables from colored dense glass cables
 */
let coloredCoveredCables = [
	"ae2:white_covered_cable",
	"ae2:orange_covered_cable",
	"ae2:magenta_covered_cable",
	"ae2:light_blue_covered_cable",
	"ae2:yellow_covered_cable",
	"ae2:lime_covered_cable",
	"ae2:pink_covered_cable",
	"ae2:gray_covered_cable",
	"ae2:light_gray_covered_cable",
	"ae2:cyan_covered_cable",
	"ae2:purple_covered_cable",
	"ae2:blue_covered_cable",
	"ae2:brown_covered_cable",
	"ae2:green_covered_cable",
	"ae2:red_covered_cable",
	"ae2:black_covered_cable",
]
addStonecutting('ae2:fluix_covered_cable', Ingredient.of(coloredCoveredCables))

let coloredCoveredDenseCables = [
	"ae2:white_covered_dense_cable",
	"ae2:orange_covered_dense_cable",
	"ae2:magenta_covered_dense_cable",
	"ae2:light_blue_covered_dense_cable",
	"ae2:yellow_covered_dense_cable",
	"ae2:lime_covered_dense_cable",
	"ae2:pink_covered_dense_cable",
	"ae2:gray_covered_dense_cable",
	"ae2:light_gray_covered_dense_cable",
	"ae2:cyan_covered_dense_cable",
	"ae2:purple_covered_dense_cable",
	"ae2:blue_covered_dense_cable",
	"ae2:brown_covered_dense_cable",
	"ae2:green_covered_dense_cable",
	"ae2:red_covered_dense_cable",
	"ae2:black_covered_dense_cable",
]
addStonecutting('ae2:fluix_covered_dense_cable', Ingredient.of(coloredCoveredDenseCables))