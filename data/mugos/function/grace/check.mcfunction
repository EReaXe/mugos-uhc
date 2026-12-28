function mugos:npc/look with storage mugos:game queue[0]
$execute unless score #$(id) mu_npc matches 1 run return 0
$scoreboard players add #$(id) mu_away 1
$execute if score #$(id) mu_away >= #grace mu run function mugos:npc/expire with storage mugos:game queue[0]
