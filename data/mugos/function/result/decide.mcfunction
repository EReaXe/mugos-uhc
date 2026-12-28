scoreboard players set #win mu 0
data modify storage mugos:game result set value {reason:"",leaders:[]}
scoreboard players set #c1 mu 0
execute if score #mu1 mu matches 1.. run scoreboard players set #c1 mu 1
scoreboard players set #c2 mu 0
execute if score #mu2 mu matches 1.. run scoreboard players set #c2 mu 1
scoreboard players set #c3 mu 0
execute if score #mu3 mu matches 1.. run scoreboard players set #c3 mu 1
scoreboard players set #c4 mu 0
execute if score #mu4 mu matches 1.. run scoreboard players set #c4 mu 1
scoreboard players set #c5 mu 0
execute if score #mu5 mu matches 1.. run scoreboard players set #c5 mu 1
scoreboard players set #c6 mu 0
execute if score #mu6 mu matches 1.. run scoreboard players set #c6 mu 1
scoreboard players set #c7 mu 0
execute if score #mu7 mu matches 1.. run scoreboard players set #c7 mu 1
scoreboard players set #c8 mu 0
execute if score #mu8 mu matches 1.. run scoreboard players set #c8 mu 1
scoreboard players set #c9 mu 0
execute if score #mu9 mu matches 1.. run scoreboard players set #c9 mu 1
scoreboard players set #c10 mu 0
execute if score #mu10 mu matches 1.. run scoreboard players set #c10 mu 1
scoreboard players set #c11 mu 0
execute if score #mu11 mu matches 1.. run scoreboard players set #c11 mu 1
scoreboard players set #c12 mu 0
execute if score #mu12 mu matches 1.. run scoreboard players set #c12 mu 1
data modify storage mugos:game queue set from storage mugos:game roster
execute if data storage mugos:game queue[0] run function mugos:result/sum with storage mugos:game queue[0]
function mugos:result/count
execute if score #cand mu matches 0 run return run data modify storage mugos:game result.reason set value "Kalan takımlar aynı anda elendi"
execute if score #cand mu matches 1 run return run data modify storage mugos:game result.reason set value "Hayatta kalan son takım"
