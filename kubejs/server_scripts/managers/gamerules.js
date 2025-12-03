ServerEvents.loaded(e => {
    if (e.server.persistentData.gameRulesInit) return;
    e.server.persistentData.gameRulesInit = true;
    e.server.gameRules.set('disableElytraMovementCheck', true);
    e.server.gameRules.set('spawnRadius', 1);
})