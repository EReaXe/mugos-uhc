scoreboard players set #armed mu 0
scoreboard players set #retry mu 0
scoreboard players set #ready mu 0
scoreboard players set #gen mu 0
execute in minecraft:overworld if data storage mugos:gen queue[0] run function mugos:gen/drain
tellraw @a {text:"Alan hazırlığı durduruldu. Oyuncular lobide kalacak.",color:"yellow"}
