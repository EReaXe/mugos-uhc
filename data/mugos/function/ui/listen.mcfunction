execute unless score @s mu_val matches -2147483648..2147483647 run scoreboard players set @s mu_val -2147483648
execute unless score @s mu_val matches -2147483648 run function mugos:ui/save
execute if score @s mu_pick matches 1.. run function mugos:ui/pick
execute if score @s mu_menu matches 1.. run function mugos:ui/route
execute unless score @s mu_menu matches 0 run scoreboard players set @s mu_menu 0
execute unless score @s mu_pick matches 0 run scoreboard players set @s mu_pick 0
scoreboard players set @s mu_val -2147483648
scoreboard players enable @s mu_menu
scoreboard players enable @s mu_pick
scoreboard players enable @s mu_val
