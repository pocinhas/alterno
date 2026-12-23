#1 only
$execute if data entity @s active_effects[{id:"minecraft:strength"}] unless data entity @s active_effects[].amplifier run function alterno:legacy_combatant/checks/weakness {strength_amplifier:0,fake_crit:$(fake_crit)}

#2 only (limitation)
$execute if data entity @s active_effects[{id:"minecraft:strength"}] if data entity @s active_effects[].amplifier run function alterno:legacy_combatant/checks/weakness {strength_amplifier:1,fake_crit:$(fake_crit)}

#none
$execute unless data entity @s active_effects[{id:"minecraft:strength"}] run function alterno:legacy_combatant/checks/weakness {strength_amplifier:-1,fake_crit:$(fake_crit)}