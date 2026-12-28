$scoreboard players operation #phaseTime mu %= #$(interval) mu
$execute if score #phaseTime mu matches 0 run damage @s $(amount) minecraft:outside_border
