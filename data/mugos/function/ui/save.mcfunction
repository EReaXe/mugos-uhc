execute store result storage mugos:ui form.v int 1 run scoreboard players get @s mu_val
execute if score @s mu_key matches 1 run return run function mugos:set_pvp with storage mugos:ui form
execute if score @s mu_key matches 2 run return run function mugos:set_delay with storage mugos:ui form
execute if score @s mu_key matches 3 run return run function mugos:set_duration with storage mugos:ui form
execute if score @s mu_key matches 4 run return run function mugos:set_shield with storage mugos:ui form
execute if score @s mu_key matches 5 run return run function mugos:set_limit with storage mugos:ui form
execute if score @s mu_key matches 6 run return run function mugos:set_meetup with storage mugos:ui form
execute if score @s mu_key matches 7 run return run function mugos:set_grace with storage mugos:ui form
execute if score @s mu_key matches 8 run return run function mugos:set_width with storage mugos:ui form
execute if score @s mu_key matches 9 run return run function mugos:set_mid with storage mugos:ui form
execute if score @s mu_key matches 10 run return run function mugos:set_late with storage mugos:ui form
execute if score @s mu_key matches 11 run return run function mugos:set_final with storage mugos:ui form
execute if score @s mu_key matches 12 run return run function mugos:set_x with storage mugos:ui form
execute if score @s mu_key matches 13 run return run function mugos:set_z with storage mugos:ui form
execute if score @s mu_key matches 14 run return run function mugos:set_gap with storage mugos:ui form
execute if score @s mu_key matches 15 run return run function mugos:set_buffer with storage mugos:ui form
execute if score @s mu_key matches 16 run return run function mugos:set_teams with storage mugos:ui form
execute if score @s mu_key matches 17 run return run function mugos:set_players with storage mugos:ui form
execute if score @s mu_key matches 18..19 run return run function mugos:ui/penalty_field {mode:"save"}
execute if score @s mu_key matches 20 run return run function mugos:set_margin with storage mugos:ui form
