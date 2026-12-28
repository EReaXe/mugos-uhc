execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 1..3 run return run tellraw @s {"text":"Aralık dışı değer.","color":"red"}
scoreboard players operation #difficulty mu = #input mu
function mugos:rules
