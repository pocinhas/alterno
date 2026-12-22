#LEGCOMBAT
#reset the modifier as its recalc every tick
execute as @a run attribute @s minecraft:attack_damage modifier remove 1-1-1-1-1
#re-enable shields for all players
execute as @a if items entity @s weapon.mainhand minecraft:shield[custom_data~{alterno:{shield_disabled:1b}}] run item modify entity @s weapon.mainhand alterno:legcombat_enable_shield