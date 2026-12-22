#update old
scoreboard players operation @s UpdateDisplayResultDmg = @s DisplayResultDmg
#update recent
execute store result score @s DisplayResultDmg run data get storage alterno:legcombat result.value 1000