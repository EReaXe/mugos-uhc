execute unless score #active mu matches 1 run return run function mugos:admin
data modify storage mugos:ui view.list set value [{"label":{"text":"Yenile","color":"aqua"},"width":148,"action":{"type":"minecraft:run_command","command":"/trigger mu_menu set 2"}}]
execute as @a[tag=mu_alive] at @s run function mugos:ui/player
execute store result storage mugos:ui view.souls int 1 run scoreboard players get #souls mu
execute store result storage mugos:ui view.left int 1 run scoreboard players get #left mu
function mugos:ui/alive with storage mugos:ui view
