execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
function mugos:ui/checks
execute store result storage mugos:ui view.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:ui view.final int 1 run scoreboard players get #final mu
execute store result storage mugos:ui view.delay int 1 run scoreboard players get #delay mu
function mugos:ui/confirm with storage mugos:ui view
