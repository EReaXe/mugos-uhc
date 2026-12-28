$execute if score #$(id) mu_away matches -1 run return 0
$execute store result score #present mu if entity @a[tag=mu_alive,scores={mu_id=$(id)}]
$execute if score #present mu matches 0 unless score #$(id) mu_npc matches 1 run return run function mugos:npc/leave with storage mugos:game queue[0]
$execute if score #present mu matches 1.. if score #$(id) mu_npc matches 1 run function mugos:npc/back with storage mugos:game queue[0]
