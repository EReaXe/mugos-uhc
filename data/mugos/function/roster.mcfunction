execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
execute store result score #online mu if entity @a[tag=mu_play]
scoreboard players operation #needed mu = #teams mu
scoreboard players operation #needed mu *= #players mu
data modify storage mugos:ui view.list set value []
execute as @a at @s run function mugos:ui/player
execute store result storage mugos:ui view.online int 1 run scoreboard players get #online mu
execute store result storage mugos:ui view.needed int 1 run scoreboard players get #needed mu
function mugos:ui/roster with storage mugos:ui view
