execute if score #active mu matches 1 run return run tellraw @s {text:"Maç devam ediyor. Ayarlar kilitli.",color:"red"}
execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players reset #input mu
$scoreboard players set #input mu $(v)
execute unless score #input mu matches 1..20000 run return run tellraw @s {text:"Takımlar arası mesafe: 1 ile 20000 arasında bir değer girin.",color:"red"}
scoreboard players operation #gap mu = #input mu
scoreboard players set #manualGap mu 1
function mugos:gen/validate
function mugos:map
