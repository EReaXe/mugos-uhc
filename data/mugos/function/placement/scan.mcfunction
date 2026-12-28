$scoreboard players set #ax mu $(x)
$scoreboard players set #az mu $(z)
scoreboard players add #ax mu 8
scoreboard players add #az mu 8
scoreboard players operation #rx mu = #ax mu
scoreboard players operation #rz mu = #az mu
scoreboard players operation #rx mu -= #gx mu
scoreboard players operation #rz mu -= #gz mu
execute if score #rx mu matches -50..50 if score #rz mu matches -50..50 positioned over motion_blocking_no_leaves run function mugos:placement/center
scoreboard players operation #rx mu = #ax mu
scoreboard players operation #rz mu = #az mu
scoreboard players operation #rx mu -= #originX mu
scoreboard players operation #rz mu -= #originZ mu
execute if score #rx mu matches ..-1 run return 0
execute if score #rx mu >= #usable mu run return 0
scoreboard players operation #ix mu = #rx mu
scoreboard players operation #ix mu /= #cell mu
scoreboard players operation #rx mu %= #cell mu
execute if score #rx mu < #pad mu run return 0
execute if score #rx mu >= #high mu run return 0
execute if score #rz mu matches ..-1 run return 0
execute if score #rz mu >= #usable mu run return 0
scoreboard players operation #iz mu = #rz mu
scoreboard players operation #iz mu /= #cell mu
scoreboard players operation #rz mu %= #cell mu
execute if score #rz mu < #pad mu run return 0
execute if score #rz mu >= #high mu run return 0
scoreboard players operation #iz mu *= #grid mu
scoreboard players operation #iz mu += #ix mu
execute store result storage mugos:gen coord.i int 1 run scoreboard players get #iz mu
function mugos:placement/probe with storage mugos:gen coord
