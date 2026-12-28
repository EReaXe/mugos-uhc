execute store result score @s mu_block run data get entity @s Age
execute if score @s mu_block matches 0.. run tag @s add mu_shop
execute if entity @s[tag=mu_shop] if score @s mu_block matches -4.. run data merge entity @s {Age:-10}
