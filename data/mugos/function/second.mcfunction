scoreboard players set #tick mu 0
function mugos:grace/tick
function mugos:tournament/check
execute unless score #active mu matches 1 run return 0
scoreboard players add #sec mu 1
function mugos:stats/sync
function mugos:events
execute if score #meet mu matches 1 run function mugos:tournament/surface
execute if score #active mu matches 1 run function mugos:tournament/display
execute if score #active mu matches 1 run function mugos:board/update
