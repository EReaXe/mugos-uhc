# Reopens the form of the refused value.
scoreboard players set #bad mu 1
execute if score @s mu_key matches 1 run function mugos:edit_pvp
execute if score @s mu_key matches 2 run function mugos:edit_delay
execute if score @s mu_key matches 3 run function mugos:edit_duration
execute if score @s mu_key matches 4 run function mugos:edit_shield
execute if score @s mu_key matches 5 run function mugos:edit_limit
execute if score @s mu_key matches 6 run function mugos:edit_meetup
execute if score @s mu_key matches 7 run function mugos:edit_grace
execute if score @s mu_key matches 8 run function mugos:edit_width
execute if score @s mu_key matches 9 run function mugos:edit_mid
execute if score @s mu_key matches 10 run function mugos:edit_late
execute if score @s mu_key matches 11 run function mugos:edit_final
execute if score @s mu_key matches 12 run function mugos:edit_x
execute if score @s mu_key matches 13 run function mugos:edit_z
execute if score @s mu_key matches 14 run function mugos:edit_gap
execute if score @s mu_key matches 15 run function mugos:edit_buffer
execute if score @s mu_key matches 16 run function mugos:edit_teams
execute if score @s mu_key matches 17 run function mugos:edit_players
execute if score @s mu_key matches 18..19 run function mugos:ui/penalty_field {mode:"edit"}
execute if score @s mu_key matches 20 run function mugos:edit_margin
scoreboard players set #bad mu 0
