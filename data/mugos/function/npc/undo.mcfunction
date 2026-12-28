scoreboard players operation @s mu_last += #lost mu
execute store result entity @s Health float 0.01 run scoreboard players get @s mu_last
