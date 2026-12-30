$scoreboard players set #ax mu $(x)
$scoreboard players set #az mu $(z)
scoreboard players add #ax mu 8
scoreboard players add #az mu 8
scoreboard players operation #rx mu = #ax mu
scoreboard players operation #rz mu = #az mu
scoreboard players operation #rx mu -= #gx mu
scoreboard players operation #rz mu -= #gz mu
execute if score #rx mu matches -50..50 if score #rz mu matches -50..50 positioned over motion_blocking_no_leaves run function mugos:placement/center
execute if score #compact mu matches 0 run return run function mugos:placement/sample
function mugos:placement/dense {lo:4,hi:12}
execute if score #retry mu matches 1.. run function mugos:placement/dense {lo:2,hi:10}
execute if score #retry mu matches 2.. run function mugos:placement/dense {lo:5,hi:13}
