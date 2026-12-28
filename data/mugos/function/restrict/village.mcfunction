execute if score #banTrade mu matches 1 if entity @e[type=minecraft:villager,distance=..6] run function mugos:restrict/trade
execute if entity @s[tag=mu_village] unless entity @e[type=minecraft:villager,distance=..6] run tag @s remove mu_village
