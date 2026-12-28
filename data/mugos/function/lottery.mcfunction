execute if score #active mu matches 1 run return run function mugos:live
execute store result score #online mu if entity @a[tag=mu_play]
scoreboard players operation #needed mu = #teams mu
scoreboard players operation #needed mu *= #players mu
execute store result storage mugos:ui view.online int 1 run scoreboard players get #online mu
execute store result storage mugos:ui view.needed int 1 run scoreboard players get #needed mu
function mugos:ui/lottery with storage mugos:ui view
