#new dmg in storage
$with id uuid @s data modify storage tiger:legcombat @(id).dmgdisplay set value $(cleandmg)

#handle decimals
with id uuid @s data modify storage tiger:legcombat @(id).dmgdisplay set string storage tiger:legcombat @(id).dmgdisplay 0 -2
with id uuid @s data modify storage tiger:legcombat @(id).dmgdisplay set string storage tiger:legcombat @(id).dmgdisplay 0 4

#show on title
with id uuid @s title @s actionbar [{"text":"Damage: "},{"storage":"tiger:legcombat","nbt":"@(id).dmgdisplay","color":"red"}]
#maybe add new line with strenght/weakness value (dmgdisplay+amplifier*3)?