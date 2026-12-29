execute if score @s mu_depth matches 0.. if entity @s[distance=..6] if score #sec mu < #limitSec mu run effect clear @s minecraft:glowing
execute if score @s mu_depth matches -10..-1 if entity @s[type=minecraft:player,distance=..6] run title @s reset
execute if entity @s[distance=..6] run return run scoreboard players set @s mu_depth -999
function mugos:tournament/penalty
