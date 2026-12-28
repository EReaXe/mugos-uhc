execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui view.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
execute store result storage mugos:ui view.final int 1 run scoreboard players get #final mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui view.delay int 1 run scoreboard players get #delay mu
data modify storage mugos:ui view.warn set value ""
execute if score #used mu matches 1 run data modify storage mugos:ui view.warn set value "\nDikkat: bu dünyada daha önce maç oynandı. Seed ve arazi aynı kalır."
function mugos:ui/confirm with storage mugos:ui view
