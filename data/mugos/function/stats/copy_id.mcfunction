scoreboard players operation @s mu_dia = @s mu_dia1
scoreboard players operation @s mu_dia += @s mu_dia2
execute store result storage mugos:npc arg.id int 1 run scoreboard players get @s mu_id
function mugos:stats/copy with storage mugos:npc arg
