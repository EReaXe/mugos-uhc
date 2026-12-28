execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 0..100 run return run tellraw @s {text:"Sınır toleransı: 0 ile 100 arasında bir değer girin.",color:"red"}
scoreboard players operation #buffer mu = #input mu
function mugos:map
