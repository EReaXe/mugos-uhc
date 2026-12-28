execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 0..175 run return run tellraw @s {text:"Meetup: 0 ile 175 arasında bir değer girin.",color:"red"}
scoreboard players set #auto mu 0
scoreboard players operation #meetup mu = #input mu
function mugos:time
