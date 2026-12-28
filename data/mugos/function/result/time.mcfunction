scoreboard players operation #whole mu = #best mu
scoreboard players operation #whole mu /= #sixty mu
scoreboard players operation #best mu %= #sixty mu
execute store result storage mugos:game show.a int 1 run scoreboard players get #whole mu
execute store result storage mugos:game show.b int 1 run scoreboard players get #best mu
execute if score #best mu matches ..9 run data modify storage mugos:game show.z set value "0"
function mugos:result/print_time with storage mugos:game show
