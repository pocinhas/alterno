#say load

#grant legcombat
scoreboard objectives add AlterTo_Legacy_Combatant trigger

#falling check
scoreboard objectives add MotionY dummy

#first retrieval
scoreboard objectives add EarlySpd dummy
scoreboard objectives add EarlyAtk dummy

#absolute value with effects value
scoreboard objectives add AbsAmplifDmg dummy
scoreboard objectives add AbsSpd dummy
scoreboard objectives add DmgDisplayResult dummy

#new dmg output
scoreboard objectives add ResultDmg dummy

#multiplier for attribute
scoreboard objectives add FakeCrit dummy

#per-player cache
scoreboard objectives add CacheAtk dummy
scoreboard objectives add CacheSpd dummy
scoreboard objectives add CacheStrength dummy
scoreboard objectives add CacheWeakness dummy
scoreboard objectives add CacheMult dummy
scoreboard objectives add CacheCritMult dummy
scoreboard objectives add CacheDisplay dummy
scoreboard players reset * CacheAtk
