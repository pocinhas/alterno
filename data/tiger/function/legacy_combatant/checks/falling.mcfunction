execute store result score @s MotionY run data get entity @s Motion[1] 1000
#execute if score @s MotionY matches ..0 run say falling
execute if score @s MotionY matches ..0 run return 1
