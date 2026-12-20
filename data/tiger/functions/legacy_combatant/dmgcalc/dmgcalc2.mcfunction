#update info for next tick
$with id uuid @s data modify storage tiger:legcombat @(id).mult set value $(mult)
$with id uuid @s data modify storage tiger:legcombat @(id).simplebasedmg set value $(simplebasedmg)
$with id uuid @s data modify storage tiger:legcombat @(id).fake_crit set value $(fake_crit)
$with id uuid @s data modify storage tiger:legcombat @(id).amplifier set value $(amplifier)
$with id uuid @s data modify storage tiger:legcombat @(id).cleandmg set value $(cleandmg)

#apply dmg change
$attribute @s minecraft:generic.attack_damage modifier add 1-1-1-1-1 legdmg $(mult) multiply


#FOR DEBUG, LEAVE COMMENTED
#$with id uuid @s data modify storage tiger:legcombat @(id).dmg set value $(dmg)
#$with id uuid @s data modify storage tiger:legcombat @(id).spd set value $(spd)
#$with id uuid @s data modify storage tiger:legcombat @(id).simplespd set value $(spd)