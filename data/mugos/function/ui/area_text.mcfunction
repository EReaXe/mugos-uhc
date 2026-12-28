data modify storage mugos:ui view.area set value "Hazır değil"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.area set value "Hazır"
scoreboard players set #pct mu 0
execute if score #ready mu matches 1 run scoreboard players set #pct mu 100
execute if score #gen mu matches 1 run scoreboard players operation #pct mu = #done mu
execute if score #gen mu matches 1 run scoreboard players operation #pct mu *= #hundred mu
execute if score #gen mu matches 1 if score #total mu matches 1.. run scoreboard players operation #pct mu /= #total mu
execute store result storage mugos:ui view.pct int 1 run scoreboard players get #pct mu
execute if score #gen mu matches 1 run function mugos:ui/area_pct with storage mugos:ui view
