$execute unless score #$(id) mu_away matches -1 run function mugos:grace/check with storage mugos:game queue[0]
data remove storage mugos:game queue[0]
execute if data storage mugos:game queue[0] run function mugos:grace/next with storage mugos:game queue[0]
