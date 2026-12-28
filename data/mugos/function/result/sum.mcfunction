$execute if score #$(id) mu_away matches 0.. run scoreboard players operation #$(id) mu_life = #sec mu
data remove storage mugos:game queue[0]
execute if data storage mugos:game queue[0] run function mugos:result/sum with storage mugos:game queue[0]
