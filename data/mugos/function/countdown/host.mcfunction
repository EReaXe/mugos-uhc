scoreboard players set #connected mu 0
execute as @a if score @s mu_hostid = #hostId mu run scoreboard players set #connected mu 1
execute if score #connected mu matches 0 run function mugos:countdown/cancel
