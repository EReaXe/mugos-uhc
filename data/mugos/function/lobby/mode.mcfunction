execute unless entity @s[tag=mu_admin] run return 0
execute unless score #lobby mu matches 1 run return run function mugos:ui/need_lobby
execute if score #active mu matches 1 run return 0
execute if entity @s[gamemode=creative] run return run gamemode adventure @s
gamemode creative @s
