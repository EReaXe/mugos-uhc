execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
function mugos:config/derive
execute store result storage mugos:ui view.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:ui view.delay int 1 run scoreboard players get #delay mu
execute store result storage mugos:ui view.duration int 1 run scoreboard players get #duration mu
execute store result storage mugos:ui view.shield int 1 run scoreboard players get #shield mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui view.meetup int 1 run scoreboard players get #meetup mu
execute store result storage mugos:ui view.grace int 1 run scoreboard players get #grace mu
execute store result storage mugos:ui view.sudden int 1 run scoreboard players get #sudden mu
scoreboard players operation #lastTen mu = #limit mu
scoreboard players remove #lastTen mu 10
execute store result storage mugos:ui view.lastten int 1 run scoreboard players get #lastTen mu
function mugos:ui/time with storage mugos:ui view
