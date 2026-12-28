tellraw @s {text:"Bu boyut turnuvaya kapalı.",color:"red"}
execute store result storage mugos:game back.id int 1 run scoreboard players get @s mu_id
execute in minecraft:overworld run function mugos:restrict/back with storage mugos:game back
