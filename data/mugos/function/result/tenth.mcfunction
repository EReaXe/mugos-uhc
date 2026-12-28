scoreboard players operation #whole mu = #best mu
scoreboard players operation #whole mu /= #ten mu
scoreboard players operation #best mu %= #ten mu
execute store result storage mugos:game show.a int 1 run scoreboard players get #whole mu
execute store result storage mugos:game show.b int 1 run scoreboard players get #best mu
function mugos:result/print_tenth with storage mugos:game show
