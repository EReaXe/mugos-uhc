execute unless score @s mu_id matches 1.. run scoreboard players add #uid mu 1
execute unless score @s mu_id matches 1.. run scoreboard players operation @s mu_id = #uid mu
execute store result storage mugos:game back.id int 1 run scoreboard players get @s mu_id
data modify storage mugos:game back.pos set from entity @s Pos
function mugos:restrict/position with storage mugos:game back
