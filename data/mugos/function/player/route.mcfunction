execute if score @s uhc matches 1 run return run function mugos:player/menu
execute if score @s uhc matches 2 run return run function mugos:player/team
execute if score @s uhc matches 3 run return run function mugos:player/coords
execute if score @s uhc matches 4 run return run function mugos:player/team
execute if score @s uhc matches 5 run return run function mugos:player/rules
execute if score @s uhc matches 6 run return run function mugos:player/config
execute if score @s uhc matches 7 run return run function mugos:player/status
execute if score @s uhc matches 8 run return run function mugos:player/status
execute if score @s uhc matches 9 run return run function mugos:player/status
execute if score @s uhc matches 10 run return run function mugos:player/report
execute if score @s uhc matches 11 run return run function mugos:player/help
execute if score @s uhc matches 12 run return run function mugos:player/chat
execute if score @s uhc matches 21..26 run return run function mugos:player/report_send
execute if score @s uhc matches 31..35 run return run function mugos:player/help_send
execute if score @s uhc matches 100 run return run function mugos:player/admin
execute if score @s uhc matches 100001.. run function mugos:player/report_pick
