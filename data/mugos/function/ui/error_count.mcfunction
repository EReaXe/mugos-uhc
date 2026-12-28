execute store result storage mugos:ui view.online int 1 run scoreboard players get #online mu
execute store result storage mugos:ui view.needed int 1 run scoreboard players get #needed mu
execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
scoreboard players operation #diff mu = #needed mu
scoreboard players operation #diff mu -= #online mu
data modify storage mugos:ui view.fix set value "eksik"
execute if score #diff mu matches ..-1 run data modify storage mugos:ui view.fix set value "fazla"
execute if score #diff mu matches ..-1 run scoreboard players operation #diff mu *= #neg mu
execute store result storage mugos:ui view.diff int 1 run scoreboard players get #diff mu
function mugos:ui/error_count_show with storage mugos:ui view
