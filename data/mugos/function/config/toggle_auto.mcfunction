execute unless score #active mu matches 0 run return 0
scoreboard players set #flip mu 1
scoreboard players operation #flip mu -= #auto mu
scoreboard players operation #auto mu = #flip mu
execute if score #auto mu matches 1 run scoreboard players set #ready mu 0
function mugos:settings
