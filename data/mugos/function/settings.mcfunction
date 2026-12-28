execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
data modify storage mugos:ui view.mode set value "Kapalı"
execute if score #auto mu matches 1 run data modify storage mugos:ui view.mode set value "Açık"
execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui view.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
function mugos:ui/settings with storage mugos:ui view
