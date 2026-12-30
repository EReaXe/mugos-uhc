execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
execute store result storage mugos:ui view.mid int 1 run scoreboard players get #mid mu
execute store result storage mugos:ui view.late int 1 run scoreboard players get #late mu
execute store result storage mugos:ui view.final int 1 run scoreboard players get #final mu
execute store result storage mugos:ui view.x int 1 run scoreboard players get #x mu
execute store result storage mugos:ui view.z int 1 run scoreboard players get #z mu
execute store result storage mugos:ui view.gap int 1 run scoreboard players get #gap mu
execute store result storage mugos:ui view.buffer int 1 run scoreboard players get #buffer mu
function mugos:ui/flag {k:"center",s:"checkCenter"}
execute store result storage mugos:ui view.margin int 1 run scoreboard players get #margin mu
data modify storage mugos:ui view.gapMode set value "otomatik"
data modify storage mugos:ui view.marginMode set value "otomatik"
execute if score #manualGap mu matches 1 run data modify storage mugos:ui view.gapMode set value "elle"
execute if score #manualMargin mu matches 1 run data modify storage mugos:ui view.marginMode set value "elle"
function mugos:ui/area_text
function mugos:ui/map with storage mugos:ui view
