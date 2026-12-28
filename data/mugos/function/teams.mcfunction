execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui view.online int 1 if entity @a[tag=mu_play]
execute store result storage mugos:ui view.noteam int 1 if entity @a[tag=mu_play,team=]
data modify storage mugos:ui view.mode set value "Kapalı"
execute if score #auto mu matches 1 run data modify storage mugos:ui view.mode set value "Açık"
function mugos:ui/teams with storage mugos:ui view
