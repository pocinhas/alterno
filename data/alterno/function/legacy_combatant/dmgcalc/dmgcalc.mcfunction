#calc AbsAmplifDmg
$execute store result score @s AbsAmplifDmg run compute default integer {type:sub,left:{type:sub,left:{type:abs,input:{type:score,target:{type:context,target:"this"},score:"EarlyAtk"}},right:{type:mul,inputs:[3000,{type:add,inputs:[$(strength_amplifier),1]}]}},right:{type:mul,inputs:[-4000,{type:add,inputs:[$(weakness_amplifier),1]}]}}

#calc AbsSpd
execute store result score @s AbsSpd run compute default integer {type:abs,input:{type:sub,left:{type:score,target:{type:context,target:"this"},score:"EarlySpd"},right:196000}}

#calc normal ResultDmg (sword speed or slightly faster)
execute if score @s EarlySpd matches ..198900 store result score @s ResultDmg run compute default float {type:mul,inputs:[{type:pow,base:1.8,exponent:{type:add,inputs:[{type:mul,inputs:[-0.00005,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]},{type:mul,inputs:[-0.00001,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}]}]}},{type:add,inputs:[{type:mul,inputs:[0.00028,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]},{type:mul,inputs:[0.0275118156435,{type:sqrt,input:{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}}}]},{type:mul,inputs:[0.00000024,{type:from_int,input:{type:score,target:"this",score:"AbsSpd"}},{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]}]}]} 1000

#calc fast weapons (2+) ResultDmg
execute if score @s EarlySpd matches 199000.. store result score @s ResultDmg run compute default float {type:mul,inputs:[{type:pow,base:1.8,exponent:{type:sub,left:{type:mul,inputs:[0.00005,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]},right:0.029}},{type:add,inputs:[{type:mul,inputs:[0.000976,{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}}]},1.481]}]} 1000
execute store result storage alterno:legcombat result.value float 0.001 run scoreboard players get @s ResultDmg

#check for weapon updates
function alterno:legacy_combatant/dmgdisplay/updatevalues

#decimals
data modify storage alterno:legcombat result.value set string storage alterno:legcombat result.value 0 -2
#display dmg
execute unless score @s UpdateDisplayResultDmg = @s DisplayResultDmg run function alterno:legacy_combatant/dmgdisplay/showdmg

#calc MultDmg
$execute store result score @s MultDmg run compute default float {type:sub,left:{type:div,left:{type:mul,inputs:[$(fake_crit),{type:add,inputs:[{type:from_int,input:{type:score,target:"this",score:"ResultDmg"}},{type:mul,inputs:[3000,{type:add,inputs:[$(strength_amplifier),1]}]},{type:mul,inputs:[-4000,{type:add,inputs:[$(weakness_amplifier),1]}]}]}]},right:{type:add,inputs:[{type:from_int,input:{type:score,target:"this",score:"AbsAmplifDmg"}},{type:mul,inputs:[3000,{type:add,inputs:[$(strength_amplifier),1]}]},{type:mul,inputs:[-4000,{type:add,inputs:[$(weakness_amplifier),1]}]}]}},right:1} 1000
execute store result storage alterno:legcombat mult.value float 0.001 run scoreboard players get @s MultDmg

#apply attribute
function alterno:legacy_combatant/dmgcalc/applymultiplier with storage alterno:legcombat mult
