#calc AbsAmplifDmg
$execute store result score @s AbsAmplifDmg run compute default integer {type:sub,left:{type:add,inputs:[{type:score,target:{type:context,target:"this"},score:"EarlyAtk"},{type:mul,inputs:[4000,{type:add,inputs:[$(weakness_amplifier),1]}]}]},right:{type:mul,inputs:[3000,{type:add,inputs:[$(strength_amplifier),1]}]}}
execute if score @s EarlyAtk matches ..0 run scoreboard players set @s AbsAmplifDmg 0
execute if score @s AbsAmplifDmg matches ..-1 run scoreboard players set @s AbsAmplifDmg 0

#calc AbsSpd
execute store result score @s AbsSpd run compute default integer {type:abs,input:{type:sub,left:{type:score,target:{type:context,target:"this"},score:"EarlySpd"},right:196000}}


#calc DisplayDmg
scoreboard players operation @s DmgDisplayAtk = @s EarlyAtk
execute if score @s DmgDisplayAtk matches ..-1 run scoreboard players set @s DmgDisplayAtk 0


#calc normal ResultDmg (sword speed or slightly faster)
execute if score @s AbsSpd matches ..2999 store result score @s ResultDmg run compute default float {type:mul,inputs:[{type:pow,base:1.8,exponent:{type:add,inputs:[{type:mul,inputs:[-0.00005,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]},{type:mul,inputs:[-0.00001,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]}]}},{type:add,inputs:[{type:mul,inputs:[0.368,{type:pow,base:{type:mul,inputs:[0.001,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]},exponent:0.37}]},{type:mul,inputs:[0.00024,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]}]},{type:mul,inputs:[0.001,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]}]} 1000

#calc >3 speed
execute if score @s AbsSpd matches 3000.. store result score @s ResultDmg run compute default float {type:mul,inputs:[{type:pow,base:2.0,exponent:{type:mul,inputs:[0.000001,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]}},{type:mul,inputs:[0.0007,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]}]} 1000



#calc normal DisplayDmg (sword speed or slightly faster)
execute if score @s AbsSpd matches ..2999 store result score @s DmgDisplayResult run compute default float {type:mul,inputs:[{type:pow,base:1.8,exponent:{type:add,inputs:[{type:mul,inputs:[-0.00005,{type:from_int,input:{type:score,target:"this",score:"DmgDisplayAtk"}}]},{type:mul,inputs:[-0.00001,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]}]}},{type:add,inputs:[{type:mul,inputs:[0.368,{type:pow,base:{type:mul,inputs:[0.001,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]},exponent:0.37}]},{type:mul,inputs:[0.00024,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]}]},{type:mul,inputs:[0.001,{type:from_int,input:{type:score,target:"this",score:"DmgDisplayAtk"}}]}]} 1000

#calc >3 speed DisplayDmg
execute if score @s AbsSpd matches 3000.. store result score @s DmgDisplayResult run compute default float {type:mul,inputs:[{type:pow,base:2.0,exponent:{type:mul,inputs:[0.000001,{type:from_int,input:{type:score,target:"this",score:"DmgDisplayAtk"}}]}},{type:mul,inputs:[0.0007,{type:from_int,input:{type:score,target:"this",score:"DmgDisplayAtk"}}]}]} 1000
execute store result storage alterno:legcombat result.value float 0.001 run scoreboard players get @s DmgDisplayResult



#check for weapon updates
function alterno:legacy_combatant/dmgdisplay/updatevalues

#decimals
execute unless score @s DmgDisplayResult matches ..1000 run data modify storage alterno:legcombat result.value set string storage alterno:legcombat result.value 0 -2
#display dmg
execute unless score @s UpdateDisplayResultDmg = @s DisplayResultDmg run function alterno:legacy_combatant/dmgdisplay/showdmg

#calc MultDmg
$execute store result score @s MultDmg run compute default float {type:sub,left:{type:div,left:{type:mul,inputs:[$(fake_crit),{type:add,inputs:[{type:from_int,input:{type:score,target:{type:context,target:"this"},score:"ResultDmg"}},{type:mul,inputs:[3000,{type:add,inputs:[$(strength_amplifier),1]}]},{type:mul,inputs:[-4000,{type:add,inputs:[$(weakness_amplifier),1]}]}]}]},right:{type:add,inputs:[{type:from_int,input:{type:score,target:{type:context,target:"this"},score:"AbsAmplifDmg"}},{type:mul,inputs:[3000,{type:add,inputs:[$(strength_amplifier),1]}]},{type:mul,inputs:[-4000,{type:add,inputs:[$(weakness_amplifier),1]}]}]}},right:1} 1000
execute store result storage alterno:legcombat mult.value float 0.001 run scoreboard players get @s MultDmg

#apply attribute
function alterno:legacy_combatant/dmgcalc/applymultiplier with storage alterno:legcombat mult