execute unless score #active mu matches 1 run return 0
scoreboard players set #combat mu 1
gamerule pvp true
execute as @e[type=minecraft:mannequin,tag=mu_npc] run data merge entity @s {Invulnerable:0b}
title @a title {text:"PvP açık!",color:"red"}
