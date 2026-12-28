execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 5..1000 run return run tellraw @s {text:"Ani ölüm genişliği: 5 ile 1000 arasında bir değer girin.",color:"red"}
scoreboard players operation #late mu = #input mu
function mugos:map
