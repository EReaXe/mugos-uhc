execute unless score #active mu matches 1 run return 0
scoreboard players set #combat mu 0
gamerule pvp false
execute as @e[type=minecraft:mannequin,tag=mu_npc] run data merge entity @s {Invulnerable:1b}
title @a title {text:"PvP kapalı!",color:"green"}
team modify mu1 friendlyFire false
team modify mu2 friendlyFire false
team modify mu3 friendlyFire false
team modify mu4 friendlyFire false
team modify mu5 friendlyFire false
team modify mu6 friendlyFire false
team modify mu7 friendlyFire false
team modify mu8 friendlyFire false
team modify mu9 friendlyFire false
team modify mu10 friendlyFire false
team modify mu11 friendlyFire false
team modify mu12 friendlyFire false
