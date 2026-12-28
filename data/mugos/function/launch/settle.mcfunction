scoreboard players add #settle mu 1
scoreboard players set #calm mu 1
execute as @a[tag=mu_alive] at @s unless loaded ~ ~ ~ run scoreboard players set #calm mu 0
execute if score #settle mu matches 40.. if score #calm mu matches 1 run return run function mugos:launch/release with storage mugos:game settings
execute if score #settle mu matches 400.. run function mugos:launch/release with storage mugos:game settings
