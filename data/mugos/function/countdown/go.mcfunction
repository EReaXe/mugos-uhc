scoreboard players set #armed mu 0
scoreboard players set #launch mu 1
tag @a remove mu_counted
title @a reset
execute if score #console mu matches 1 run function mugos:start
execute if score #console mu matches 0 as @a if score @s mu_hostid = #hostId mu at @s run function mugos:countdown/authorize
scoreboard players set #launch mu 0
execute unless score #active mu matches 1 run function mugos:countdown/cancel
