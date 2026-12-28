execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches -29000000..29000000 run return run tellraw @s {text:"Merkez Z: -29000000 ile 29000000 arasında bir değer girin.",color:"red"}
scoreboard players operation #z mu = #input mu
function mugos:map
