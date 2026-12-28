execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
scoreboard players set #tmp mu 1
scoreboard players operation #tmp mu -= #spectate mu
scoreboard players operation #spectate mu = #tmp mu
function mugos:world
