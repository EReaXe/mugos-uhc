function mugos:launch/unlock
scoreboard players set @s mu_left 0
scoreboard players set @s mu_dirty 1
$execute unless entity @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)}] run return 0
$tp @s @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1]
$item replace entity @s armor.head from entity @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] armor.head
$item replace entity @s armor.chest from entity @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] armor.chest
$item replace entity @s armor.legs from entity @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] armor.legs
$item replace entity @s armor.feet from entity @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] armor.feet
$item replace entity @s weapon.offhand from entity @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] weapon.offhand
execute store result score #h mu run data get entity @s Health 100
scoreboard players set #a mu 0
execute store result score #a mu run data get entity @s AbsorptionAmount 100
scoreboard players operation #h mu += #a mu
$scoreboard players operation #h mu -= @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] mu_real
scoreboard players set @s mu_debt 0
execute if score #h mu matches 1.. run scoreboard players operation @s mu_debt = #h mu
$execute if score @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] mu_depth matches -999.. run scoreboard players operation @s mu_depth = @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)},limit=1] mu_depth
