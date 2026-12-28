# -999 yüzeyde, negatif değerler hasara kalan süre, 0 ve üstü ceza süresi.
execute if score @s mu_depth matches -999 run function mugos:tournament/first_exit {duration:"reenter"}
execute unless score @s mu_depth matches -999.. run function mugos:tournament/first_exit {duration:"rise"}
scoreboard players add @s mu_depth 1
execute if score @s mu_depth matches ..-1 if entity @s[type=minecraft:player] run function mugos:tournament/warn
execute if score @s mu_depth matches ..-1 run return 0
execute if score @s mu_depth matches 0 if entity @s[type=minecraft:player] run title @s reset
scoreboard players operation #phaseTime mu = @s mu_depth
execute if score #phaseTime mu < #mild mu run return run function mugos:tournament/hit {interval:"hitA",amount:1}
scoreboard players operation #phaseTime mu -= #mild mu
execute if score #phaseTime mu < #harder mu run return run function mugos:tournament/hit {interval:"hitB",amount:2}
scoreboard players operation #phaseTime mu -= #harder mu
function mugos:tournament/hit {interval:"hitC",amount:2}
