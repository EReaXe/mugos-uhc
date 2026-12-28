execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set #flip mu 1
$scoreboard players operation #flip mu -= #$(key) mu
$scoreboard players operation #$(key) mu = #flip mu
function mugos:bans
