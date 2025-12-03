// priority: 0

function removeBoltItems(metals) {
    metals.forEach((metal) => {
        removeItems([
            `dndecor:${metal}_cross_bolt`,
            `dndecor:${metal}_dash_bolt`,
            `dndecor:${metal}_dot_bolt`,
            `dndecor:${metal}_flat_bolt`,
        ]);
    });
}

removeBoltItems([
    "lead",
    "tin",
    "aluminum",
    "nickel",
    "steel",
    "bronze",
    "cast_iron"
]);