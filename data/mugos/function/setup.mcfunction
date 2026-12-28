execute if score #active mu matches 1 run return 0
execute if score #lobby mu matches 1 run return run function mugos:lobby/gather
execute unless entity @a run return 0
execute if entity @s[type=player] at @s unless dimension minecraft:overworld run return run tellraw @s {text:"Lobi için önce ana dünyaya dönün.",color:"yellow"}
execute if entity @s[type=player] at @s run return run function mugos:lobby/create
execute in minecraft:overworld as @a[distance=0..,limit=1] at @s run function mugos:lobby/create
