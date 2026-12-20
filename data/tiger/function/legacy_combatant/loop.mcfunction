#attribute @s minecraft:generic.attack_speed base set 200

#apply critamplifier 1.5
execute as @a[tag=legcombat] if function tiger:legacy_combatant/checks/sprinting if function tiger:legacy_combatant/checks/falling if function tiger:legacy_combatant/checks/onground run function tiger:legacy_combatant/checks/strength {fake_crit:1.5}

#apply critamplifier 1.0
execute as @a[tag=legcombat] run function tiger:legacy_combatant/checks/strength {fake_crit:1.0}