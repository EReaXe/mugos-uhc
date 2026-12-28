function mugos:player/kills
scoreboard players add @s mu_kill 0
execute store result storage mugos:ui view.mykills int 1 run scoreboard players get @s mu_kill
execute store result storage mugos:ui view.teamkills int 1 run scoreboard players get #tk mu
function mugos:player/status_mine with storage mugos:ui view
