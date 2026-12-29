execute if score @s mu_real < @s mu_cap run scoreboard players operation @s mu_cap = @s mu_real
execute store result storage mugos:npc label.id int 1 run scoreboard players get @s mu_id
