execute store result score #lx mu run data get entity @s Pos[0]
scoreboard players operation #lx mu /= #sixteen mu
scoreboard players operation #lx mu *= #sixteen mu
scoreboard players add #lx mu 8
execute store result storage mugos:game lobby.x int 1 run scoreboard players get #lx mu
execute store result score #lz mu run data get entity @s Pos[2]
scoreboard players operation #lz mu /= #sixteen mu
scoreboard players operation #lz mu *= #sixteen mu
scoreboard players add #lz mu 8
execute store result storage mugos:game lobby.z int 1 run scoreboard players get #lz mu
function mugos:lobby/place with storage mugos:game lobby
