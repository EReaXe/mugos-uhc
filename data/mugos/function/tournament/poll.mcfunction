scoreboard players set #poll mu 0
execute unless score #lobby mu matches 1 run return run scoreboard players set #pending mu 0
execute store result score #online mu if entity @a[tag=mu_play]
execute unless score #online mu = #requested mu run return 0
scoreboard players operation #required mu = #teams mu
scoreboard players operation #required mu *= #players mu
execute unless score #required mu = #requested mu run return run scoreboard players set #pending mu 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu1]
execute if score #teams mu matches 1.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu2]
execute if score #teams mu matches 2.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu3]
execute if score #teams mu matches 3.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu4]
execute if score #teams mu matches 4.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu5]
execute if score #teams mu matches 5.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu6]
execute if score #teams mu matches 6.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu7]
execute if score #teams mu matches 7.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu8]
execute if score #teams mu matches 8.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu9]
execute if score #teams mu matches 9.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu10]
execute if score #teams mu matches 10.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu11]
execute if score #teams mu matches 11.. unless score #checked mu = #players mu run return 0
execute store result score #checked mu if entity @a[tag=mu_play,team=mu12]
execute if score #teams mu matches 12.. unless score #checked mu = #players mu run return 0
scoreboard players set #pending mu 0
execute as @a[tag=mu_admin] if score @s mu_hostid = #hostId mu at @s run function mugos:start
