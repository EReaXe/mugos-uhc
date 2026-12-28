execute unless score #active mu matches 1 run return run function mugos:admin
execute if score #combat mu matches 1 run data modify storage mugos:ui view.state set value "açık"
execute if score #combat mu matches 0 run data modify storage mugos:ui view.state set value "kapalı"
execute store result storage mugos:ui view.left int 1 run scoreboard players get #left mu
data modify storage mugos:ui view.clock set value "00:00"
function mugos:ui/clock with storage mugos:hud time
function mugos:ui/live with storage mugos:ui view
