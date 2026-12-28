execute unless score #active mu matches 1 run return run function mugos:player/nomatch
function mugos:ui/match
data modify storage mugos:ui view.mine set value ""
execute if score @s mu_round = #round mu run function mugos:player/status_kills
function mugos:player/status_show with storage mugos:ui view
