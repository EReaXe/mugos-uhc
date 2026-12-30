execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 100..50000 run return run tellraw @s {text:"Başlangıç genişliği: 100 ile 50000 arasında bir değer girin.",color:"red"}
scoreboard players set #auto mu 0
scoreboard players operation #width mu = #input mu
function mugos:config/spacing
function mugos:map
