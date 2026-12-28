scoreboard players set @s mu_left 0
execute store result storage mugos:game grace.id int 1 run scoreboard players get @s mu_id
function mugos:grace/verify with storage mugos:game grace
