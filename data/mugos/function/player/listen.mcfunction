scoreboard players set #shown mu 0
scoreboard players reset @s mu_staff
execute if score @s uhc matches 99 run scoreboard players reset @s mu_key
execute if score @s uhc matches 1.. run function mugos:player/route
execute if score #shown mu matches 0 run dialog clear @s
scoreboard players set @s uhc 0
