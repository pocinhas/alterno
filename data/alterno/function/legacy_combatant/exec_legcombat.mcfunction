#data retrieval
execute store result score @s EarlySpdFastWeapon run attribute @s minecraft:attack_speed get 10
execute store result score @s EarlySpd run attribute @s minecraft:attack_speed get 1000
execute store result score @s EarlyAtk run attribute @s minecraft:attack_damage get 1000

#apply critamplifier 1.5, function order is strength -> weakness -> dmgcalc
execute if function alterno:legacy_combatant/checks/onground if function alterno:legacy_combatant/checks/falling if function alterno:legacy_combatant/checks/sprinting run function alterno:legacy_combatant/checks/strength {fake_crit:1.5}

#apply critamplifier 1.0, function order is strength -> weakness -> dmgcalc
function alterno:legacy_combatant/checks/strength {fake_crit:1.0}

#sword blocking
execute if items entity @s weapon.mainhand #minecraft:swords unless items entity @s weapon.mainhand *[custom_data~{alterno:{legcombat:1b}}] run item modify entity @s weapon.mainhand alterno:legcombat_sword_blocking

#disable offhand shield
execute if items entity @s weapon.offhand minecraft:shield[!custom_data~{alterno:{shield_disabled:1b}}] run item modify entity @s weapon.offhand alterno:legcombat_disable_shield