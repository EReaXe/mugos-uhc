execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 20..180 run return run tellraw @s {text:"Final zamanı: 20 ile 180 arasında bir değer girin.",color:"red"}
scoreboard players set #auto mu 0
scoreboard players operation #limit mu = #input mu
function mugos:config/derive
function mugos:time
