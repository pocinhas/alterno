#2 decimals
execute store result score @s DmgDisplayResult run compute default integer {type:max,inputs:[0,{type:div,left:{type:add,inputs:[5000,{type:mul,inputs:[{type:score,target:"this",score:"EarlyAtk"},{type:add,inputs:[1000,{type:score,target:"this",score:"CacheMult"}]}]}]},right:10000}]}
execute unless score @s DmgDisplayResult = @s CacheDisplay run function alterno:legacy_combatant/dmgdisplay/showdmg
