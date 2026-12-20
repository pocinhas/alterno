#update old
scoreboard players operation @s tempdmgdisplay = @s dmgdisplay
#update recent
with id uuid @s execute store result score @s dmgdisplay run data get storage tiger:legcombat @(id).cleandmg 100000