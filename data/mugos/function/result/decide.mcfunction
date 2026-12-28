scoreboard players set #win mu 0
data modify storage mugos:game result set value {reason:"",leaders:[]}
scoreboard players set #c1 mu 0
execute if score #mu1 mu matches 1.. run scoreboard players set #c1 mu 1
scoreboard players set #tk1 mu 0
scoreboard players set #th1 mu 0
scoreboard players operation #ta1 mu = #mu1 mu
scoreboard players set #c2 mu 0
execute if score #mu2 mu matches 1.. run scoreboard players set #c2 mu 1
scoreboard players set #tk2 mu 0
scoreboard players set #th2 mu 0
scoreboard players operation #ta2 mu = #mu2 mu
scoreboard players set #c3 mu 0
execute if score #mu3 mu matches 1.. run scoreboard players set #c3 mu 1
scoreboard players set #tk3 mu 0
scoreboard players set #th3 mu 0
scoreboard players operation #ta3 mu = #mu3 mu
scoreboard players set #c4 mu 0
execute if score #mu4 mu matches 1.. run scoreboard players set #c4 mu 1
scoreboard players set #tk4 mu 0
scoreboard players set #th4 mu 0
scoreboard players operation #ta4 mu = #mu4 mu
scoreboard players set #c5 mu 0
execute if score #mu5 mu matches 1.. run scoreboard players set #c5 mu 1
scoreboard players set #tk5 mu 0
scoreboard players set #th5 mu 0
scoreboard players operation #ta5 mu = #mu5 mu
scoreboard players set #c6 mu 0
execute if score #mu6 mu matches 1.. run scoreboard players set #c6 mu 1
scoreboard players set #tk6 mu 0
scoreboard players set #th6 mu 0
scoreboard players operation #ta6 mu = #mu6 mu
scoreboard players set #c7 mu 0
execute if score #mu7 mu matches 1.. run scoreboard players set #c7 mu 1
scoreboard players set #tk7 mu 0
scoreboard players set #th7 mu 0
scoreboard players operation #ta7 mu = #mu7 mu
scoreboard players set #c8 mu 0
execute if score #mu8 mu matches 1.. run scoreboard players set #c8 mu 1
scoreboard players set #tk8 mu 0
scoreboard players set #th8 mu 0
scoreboard players operation #ta8 mu = #mu8 mu
scoreboard players set #c9 mu 0
execute if score #mu9 mu matches 1.. run scoreboard players set #c9 mu 1
scoreboard players set #tk9 mu 0
scoreboard players set #th9 mu 0
scoreboard players operation #ta9 mu = #mu9 mu
scoreboard players set #c10 mu 0
execute if score #mu10 mu matches 1.. run scoreboard players set #c10 mu 1
scoreboard players set #tk10 mu 0
scoreboard players set #th10 mu 0
scoreboard players operation #ta10 mu = #mu10 mu
scoreboard players set #c11 mu 0
execute if score #mu11 mu matches 1.. run scoreboard players set #c11 mu 1
scoreboard players set #tk11 mu 0
scoreboard players set #th11 mu 0
scoreboard players operation #ta11 mu = #mu11 mu
scoreboard players set #c12 mu 0
execute if score #mu12 mu matches 1.. run scoreboard players set #c12 mu 1
scoreboard players set #tk12 mu 0
scoreboard players set #th12 mu 0
scoreboard players operation #ta12 mu = #mu12 mu
data modify storage mugos:game queue set from storage mugos:game roster
execute if data storage mugos:game queue[0] run function mugos:result/sum with storage mugos:game queue[0]
function mugos:result/count
execute if score #cand mu matches 0 run return run data modify storage mugos:game result.reason set value "Kalan takımlar aynı anda elendi"
execute if score #cand mu matches 1 run return run data modify storage mugos:game result.reason set value "Hayatta kalan son takım"
function mugos:result/step {key:"tk"}
execute if score #cand mu matches 1 run return run data modify storage mugos:game result.reason set value "En çok rakip öldürme"
function mugos:result/step {key:"ta"}
execute if score #cand mu matches 1 run return run data modify storage mugos:game result.reason set value "Öldürme eşit, daha çok hayatta kalan oyuncu"
function mugos:result/step {key:"th"}
execute if score #cand mu matches 1 run return run data modify storage mugos:game result.reason set value "Öldürme ve oyuncu sayısı eşit, daha yüksek toplam can"
data modify storage mugos:game result.reason set value "Öldürme, hayatta kalan oyuncu ve can eşit"
execute if score #c1 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t1
execute if score #c2 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t2
execute if score #c3 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t3
execute if score #c4 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t4
execute if score #c5 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t5
execute if score #c6 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t6
execute if score #c7 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t7
execute if score #c8 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t8
execute if score #c9 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t9
execute if score #c10 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t10
execute if score #c11 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t11
execute if score #c12 mu matches 1 run data modify storage mugos:game result.leaders append from storage mugos:ui view.t12
