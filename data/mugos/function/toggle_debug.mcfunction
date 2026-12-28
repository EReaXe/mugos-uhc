execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
scoreboard players set #tmp mu 1
scoreboard players operation #tmp mu -= #debug mu
scoreboard players operation #debug mu = #tmp mu
function mugos:world
