#1 only
$execute if data entity @s active_effects[{id:"minecraft:weakness"}] unless data entity @s active_effects[].amplifier run function alterno:legacy_combatant/dmgcalc/dmgcalc {strength_amplifier:$(strength_amplifier),weakness_amplifier:0,fake_crit:$(fake_crit)}

#2 only (limitation)
$execute if data entity @s active_effects[{id:"minecraft:weakness"}] if data entity @s active_effects[].amplifier run function alterno:legacy_combatant/dmgcalc/dmgcalc {strength_amplifier:$(strength_amplifier),weakness_amplifier:1,fake_crit:$(fake_crit)}

#none
$execute unless data entity @s active_effects[{id:"minecraft:weakness"}] run function alterno:legacy_combatant/dmgcalc/dmgcalc {strength_amplifier:$(strength_amplifier),weakness_amplifier:-1,fake_crit:$(fake_crit)}
