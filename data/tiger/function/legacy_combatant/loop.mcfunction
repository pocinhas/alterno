execute as @a run attribute @s minecraft:attack_damage modifier remove 1-1-1-1-1
execute as @a[tag=legcombat] run attribute @s minecraft:attack_speed base set 200

#data retrieval
execute as @a[tag=legcombat] store result score @s EarlySpdFastWeapon run attribute @s minecraft:attack_speed get 10
execute as @a[tag=legcombat] store result score @s EarlySpd run attribute @s minecraft:attack_speed get 1000
execute as @a[tag=legcombat] store result score @s EarlyAtk run attribute @s minecraft:attack_damage get 1000

#apply critamplifier 1.5
execute as @a[tag=legcombat] if function tiger:legacy_combatant/checks/onground if function tiger:legacy_combatant/checks/falling if function tiger:legacy_combatant/checks/sprinting run function tiger:legacy_combatant/checks/strength {fake_crit:1.5}

#apply critamplifier 1.0
execute as @a[tag=legcombat] run function tiger:legacy_combatant/checks/strength {fake_crit:1.0}