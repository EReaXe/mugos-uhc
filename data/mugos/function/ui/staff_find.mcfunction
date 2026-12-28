# Tags the online player chosen by @s (mu_target) with mu_picked.
tag @a remove mu_picked
scoreboard players operation #pick mu = @s mu_target
execute as @a if score @s mu_id = #pick mu run tag @s add mu_picked
