#if cache is to be used, comes back after 1 instruction
function alterno:legacy_combatant/dmgcalc/cache

#select the cached multiplier each tick
execute store result score @s FakeCrit run function alterno:legacy_combatant/checks/crit
execute if score @s FakeCrit matches 10 store result storage alterno:legcombat mult.value float 0.001 run scoreboard players get @s CacheMult
execute if score @s FakeCrit matches 15 store result storage alterno:legcombat mult.value float 0.001 run scoreboard players get @s CacheCritMult

#apply attribute
function alterno:legacy_combatant/dmgcalc/applymultiplier with storage alterno:legcombat mult
