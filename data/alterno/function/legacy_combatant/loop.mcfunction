execute as @a run attribute @s minecraft:attack_damage modifier remove 1-1-1-1-1

#execute as legacy combatant
execute as @a[tag=legcombat] run function alterno:legacy_combatant/exec_legcombat

#remove blocking for nonlegcombat
execute as @a[tag=!legcombat] if items entity @s weapon.mainhand *[custom_data~{alterno:{legcombat:1b}}] run item modify entity @s weapon.mainhand alterno:legcombat_remove_blocking

#re-enable shield for nonlegcombat
execute as @a[tag=!legcombat] if items entity @s weapon.offhand minecraft:shield[custom_data~{alterno:{shield_disabled:1b}}] run item modify entity @s weapon.offhand alterno:legcombat_enable_shield
execute as @a[tag=!legcombat] if items entity @s weapon.mainhand minecraft:shield[custom_data~{alterno:{shield_disabled:1b}}] run item modify entity @s weapon.mainhand alterno:legcombat_enable_shield


#trigger legcombat
execute as @a[scores={AlterTo_Legacy_Combatant=1..}] run function alterno:legacy_combatant/grant/grant_self
scoreboard players enable @a AlterTo_Legacy_Combatant