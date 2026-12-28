execute unless score @s mu_val matches -2147483648..2147483647 run scoreboard players set @s mu_val -2147483648
scoreboard players set #shown mu 1
execute unless score @s mu_val matches -2147483648 run scoreboard players set #shown mu 0
execute if score @s mu_pick matches 1.. run scoreboard players set #shown mu 0
execute if score @s mu_menu matches 1.. run scoreboard players set #shown mu 0
execute unless score @s mu_val matches -2147483648 run function mugos:ui/save
execute unless score @s mu_val matches -2147483648 if score #shown mu matches 0 run function mugos:ui/retry
execute if score #shown mu matches 0 unless score @s mu_menu matches 244 unless score @s mu_menu matches 246 run scoreboard players reset @s mu_staff
execute if score @s mu_pick matches 1.. run function mugos:ui/pick
execute if score @s mu_menu matches 1.. run function mugos:ui/route
execute if score #shown mu matches 0 run dialog clear @s
execute unless score @s mu_menu matches 0 run scoreboard players set @s mu_menu 0
execute unless score @s mu_pick matches 0 run scoreboard players set @s mu_pick 0
scoreboard players set @s mu_val -2147483648
scoreboard players enable @s mu_menu
scoreboard players enable @s mu_pick
scoreboard players enable @s mu_val
