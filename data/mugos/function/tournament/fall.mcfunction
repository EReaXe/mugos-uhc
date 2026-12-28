$execute if score #$(id) mu_away matches -1 run return 0
$scoreboard players set #$(id) mu_away -1
$scoreboard players set #$(id) mu_npc 0
$scoreboard players operation #$(id) mu_life = #sec mu
$scoreboard players remove #mu$(team) mu 1
scoreboard players set #changed mu 1
execute if score #deaths mu matches 0 run scoreboard players operation #firstClock mu = #clock mu
scoreboard players add #deaths mu 1
$execute if score #firstClock mu = #clock mu run data modify storage mugos:game firsts append from storage mugos:game roster[{id:$(id)}].name
$execute if score #mu$(team) mu matches ..0 run function mugos:messages/team_out with storage mugos:ui view.teamArg$(team)
