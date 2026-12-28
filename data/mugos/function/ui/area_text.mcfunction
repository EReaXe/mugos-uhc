data modify storage mugos:ui view.area set value "hazır değil"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.area set value "hazır"
execute unless score #gen mu matches 1 run return 0
scoreboard players operation #pct mu = #done mu
scoreboard players operation #pct mu *= #hundred mu
execute if score #total mu matches 1.. run scoreboard players operation #pct mu /= #total mu
execute store result storage mugos:ui view.pct int 1 run scoreboard players get #pct mu
function mugos:ui/area_pct with storage mugos:ui view
