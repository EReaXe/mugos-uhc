execute unless score #lobby mu matches 1 run return run function mugos:ui/need_lobby
function mugos:config/scale
execute if score #gen mu matches 1 run return run function mugos:ui/progress
execute if score #ready mu matches 1 run return run function mugos:ui/progress
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
execute store result storage mugos:ui view.x int 1 run scoreboard players get #x mu
execute store result storage mugos:ui view.z int 1 run scoreboard players get #z mu
function mugos:ui/area_confirm with storage mugos:ui view
