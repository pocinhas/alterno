#ampl1 by default
scoreboard players set @s StrengthAmp 0
#none if detects no strength
execute unless data entity @s active_effects[{id:"minecraft:strength"}] run scoreboard players set @s StrengthAmp -1
#store number if ampl exists (case 2 or above)
execute if data entity @s active_effects[{id:"minecraft:strength"}].amplifier store result score @s StrengthAmp run data get entity @s active_effects[{id:"minecraft:strength"}].amplifier

function alterno:legacy_combatant/checks/weakness