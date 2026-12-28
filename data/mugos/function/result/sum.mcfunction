$scoreboard players operation #tk$(team) mu += #$(id) mu_kill
$execute if score #$(id) mu_away matches 0.. run scoreboard players operation #th$(team) mu += #$(id) mu_real
$execute if score #$(id) mu_away matches 0.. run scoreboard players operation #$(id) mu_life = #sec mu
data remove storage mugos:game queue[0]
execute if data storage mugos:game queue[0] run function mugos:result/sum with storage mugos:game queue[0]
