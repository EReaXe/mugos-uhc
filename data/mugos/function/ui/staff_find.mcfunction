# Tags the online player chosen by @s (mu_staff) with mu_picked.
tag @a remove mu_picked
execute unless score @s mu_staff matches 1.. run return 0
scoreboard players operation #pick mu = @s mu_staff
execute as @a if score @s mu_id = #pick mu run tag @s add mu_picked
