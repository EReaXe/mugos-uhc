$execute positioned $(x) 301 $(z) positioned ~0.5 ~ ~0.5 as @a unless entity @s[tag=mu_admin,gamemode=creative] unless entity @s[distance=..5.5] run tag @s remove mu_inside
$execute positioned $(x) 301 $(z) positioned ~-6 ~-4 ~-6 as @a[dx=12,dy=3,dz=12,tag=mu_inside] unless entity @s[tag=mu_admin,gamemode=creative] run tag @s remove mu_inside
execute if entity @a[tag=!mu_inside] run function mugos:lobby/join with storage mugos:game lobby
execute as @a[gamemode=!adventure] unless entity @s[tag=mu_admin,gamemode=creative] run gamemode adventure @s
scoreboard players add #pulse mu 1
execute if score #pulse mu matches 20.. run function mugos:lobby/status
