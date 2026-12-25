#ampl1 by default
scoreboard players set @s WeaknessAmp 0
#none if detects no weakness
execute unless data entity @s active_effects[{id:"minecraft:weakness"}] run scoreboard players set @s WeaknessAmp -1
#store number if ampl exists (case 2 or above)
execute if data entity @s active_effects[{id:"minecraft:weakness"}].amplifier store result score @s WeaknessAmp run data get entity @s active_effects[{id:"minecraft:weakness"}].amplifier

function alterno:legacy_combatant/dmgcalc/dmgcalc
