execute if score @s mu_real < @s mu_cap run scoreboard players operation @s mu_cap = @s mu_real
execute store result storage mugos:npc label.id int 1 run scoreboard players get @s mu_id
scoreboard players operation #hp mu = @s mu_real
scoreboard players add #hp mu 99
scoreboard players operation #hp mu /= #hundred mu
execute store result storage mugos:npc label.hp int 1 run scoreboard players get #hp mu
