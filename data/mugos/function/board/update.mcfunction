execute unless score #sidebar mu matches 1 run return 0
data modify storage mugos:board v set from storage mugos:hud time
data modify storage mugos:board v.pvp set value "kapalı"
execute if score #combat mu matches 1 run data modify storage mugos:board v.pvp set value "açık"
execute store result storage mugos:board v.souls int 1 run scoreboard players get #souls mu
execute store result storage mugos:board v.left int 1 run scoreboard players get #left mu
execute store result storage mugos:board v.half int 1 run scoreboard players get #radius mu
execute store result storage mugos:board v.limit int 1 run scoreboard players get #limit mu
function mugos:board/lines_all {n:0}
data modify storage mugos:board v.n set value 1
execute if score #teams mu matches 1.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk1 mu 0
data modify storage mugos:board v.n set value 2
execute if score #teams mu matches 2.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk2 mu 0
data modify storage mugos:board v.n set value 3
execute if score #teams mu matches 3.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk3 mu 0
data modify storage mugos:board v.n set value 4
execute if score #teams mu matches 4.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk4 mu 0
data modify storage mugos:board v.n set value 5
execute if score #teams mu matches 5.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk5 mu 0
data modify storage mugos:board v.n set value 6
execute if score #teams mu matches 6.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk6 mu 0
data modify storage mugos:board v.n set value 7
execute if score #teams mu matches 7.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk7 mu 0
data modify storage mugos:board v.n set value 8
execute if score #teams mu matches 8.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk8 mu 0
data modify storage mugos:board v.n set value 9
execute if score #teams mu matches 9.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk9 mu 0
data modify storage mugos:board v.n set value 10
execute if score #teams mu matches 10.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk10 mu 0
data modify storage mugos:board v.n set value 11
execute if score #teams mu matches 11.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk11 mu 0
data modify storage mugos:board v.n set value 12
execute if score #teams mu matches 12.. run function mugos:board/lines with storage mugos:board v
scoreboard players set #bk12 mu 0
data modify storage mugos:game queue set from storage mugos:game roster
execute if data storage mugos:game queue[0] run function mugos:board/member with storage mugos:game queue[0]
execute if score #teams mu matches 1.. store result storage mugos:board k.k int 1 run scoreboard players get #bk1 mu
data modify storage mugos:board k.n set value 1
execute if score #teams mu matches 1.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 2.. store result storage mugos:board k.k int 1 run scoreboard players get #bk2 mu
data modify storage mugos:board k.n set value 2
execute if score #teams mu matches 2.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 3.. store result storage mugos:board k.k int 1 run scoreboard players get #bk3 mu
data modify storage mugos:board k.n set value 3
execute if score #teams mu matches 3.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 4.. store result storage mugos:board k.k int 1 run scoreboard players get #bk4 mu
data modify storage mugos:board k.n set value 4
execute if score #teams mu matches 4.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 5.. store result storage mugos:board k.k int 1 run scoreboard players get #bk5 mu
data modify storage mugos:board k.n set value 5
execute if score #teams mu matches 5.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 6.. store result storage mugos:board k.k int 1 run scoreboard players get #bk6 mu
data modify storage mugos:board k.n set value 6
execute if score #teams mu matches 6.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 7.. store result storage mugos:board k.k int 1 run scoreboard players get #bk7 mu
data modify storage mugos:board k.n set value 7
execute if score #teams mu matches 7.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 8.. store result storage mugos:board k.k int 1 run scoreboard players get #bk8 mu
data modify storage mugos:board k.n set value 8
execute if score #teams mu matches 8.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 9.. store result storage mugos:board k.k int 1 run scoreboard players get #bk9 mu
data modify storage mugos:board k.n set value 9
execute if score #teams mu matches 9.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 10.. store result storage mugos:board k.k int 1 run scoreboard players get #bk10 mu
data modify storage mugos:board k.n set value 10
execute if score #teams mu matches 10.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 11.. store result storage mugos:board k.k int 1 run scoreboard players get #bk11 mu
data modify storage mugos:board k.n set value 11
execute if score #teams mu matches 11.. run function mugos:board/kills with storage mugos:board k
execute if score #teams mu matches 12.. store result storage mugos:board k.k int 1 run scoreboard players get #bk12 mu
data modify storage mugos:board k.n set value 12
execute if score #teams mu matches 12.. run function mugos:board/kills with storage mugos:board k
