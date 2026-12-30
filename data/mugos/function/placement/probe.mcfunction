$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
execute positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players remove #px mu 3
scoreboard players remove #pz mu 3
execute positioned ~-3 ~ ~-3 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players add #px mu 6
scoreboard players add #pz mu 6
execute positioned ~3 ~ ~3 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
execute unless score #retry mu matches 1.. run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players add #px mu 5
scoreboard players remove #pz mu 5
execute positioned ~5 ~ ~-5 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
execute unless score #retry mu matches 1.. run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players remove #px mu 5
scoreboard players add #pz mu 5
execute positioned ~-5 ~ ~5 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
execute unless score #retry mu matches 2.. run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players add #px mu 5
scoreboard players add #pz mu 5
execute positioned ~5 ~ ~5 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
execute unless score #retry mu matches 2.. run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players remove #px mu 5
scoreboard players remove #pz mu 5
execute positioned ~-5 ~ ~-5 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players add #px mu 5
execute positioned ~5 ~ ~0 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players remove #px mu 5
execute positioned ~-5 ~ ~0 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players add #pz mu 5
execute positioned ~0 ~ ~5 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
$execute if score #cell$(i) mu matches 1 run return 0
scoreboard players operation #px mu = #ax mu
scoreboard players operation #pz mu = #az mu
scoreboard players remove #pz mu 5
execute positioned ~0 ~ ~-5 positioned over motion_blocking_no_leaves run function mugos:placement/inspect with storage mugos:gen coord
