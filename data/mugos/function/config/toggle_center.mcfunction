execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set #flip mu 1
scoreboard players operation #flip mu -= #checkCenter mu
scoreboard players operation #checkCenter mu = #flip mu
function mugos:map
