#if cache true, return to dmgcalc, else recalculate
execute if score @s EarlyAtk = @s CacheAtk if score @s EarlySpd = @s CacheSpd if score @s StrengthAmp = @s CacheStrength if score @s WeaknessAmp = @s CacheWeakness run return 0
function alterno:legacy_combatant/dmgcalc/calculate
function alterno:legacy_combatant/dmgdisplay/calculate

#recache
scoreboard players operation @s CacheAtk = @s EarlyAtk
scoreboard players operation @s CacheSpd = @s EarlySpd
scoreboard players operation @s CacheStrength = @s StrengthAmp
scoreboard players operation @s CacheWeakness = @s WeaknessAmp
