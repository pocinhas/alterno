#cache
scoreboard players operation @s CacheDisplay = @s DmgDisplayResult
execute store result storage alterno:legcombat result.value float 0.01 run scoreboard players get @s DmgDisplayResult

#strip float suffix
data modify storage alterno:legcombat result.value set string storage alterno:legcombat result.value 0 -1
title @s actionbar [{"text":"Damage: "},{"storage":"alterno:legcombat","nbt":"result.value","color":"red"}]
