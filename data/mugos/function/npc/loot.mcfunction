execute if data storage mugos:npc loot.equipment.head run data modify storage mugos:npc loot.Inventory append from storage mugos:npc loot.equipment.head
execute if data storage mugos:npc loot.equipment.chest run data modify storage mugos:npc loot.Inventory append from storage mugos:npc loot.equipment.chest
execute if data storage mugos:npc loot.equipment.legs run data modify storage mugos:npc loot.Inventory append from storage mugos:npc loot.equipment.legs
execute if data storage mugos:npc loot.equipment.feet run data modify storage mugos:npc loot.Inventory append from storage mugos:npc loot.equipment.feet
execute if data storage mugos:npc loot.equipment.offhand run data modify storage mugos:npc loot.Inventory append from storage mugos:npc loot.equipment.offhand
execute if data storage mugos:npc loot.Inventory[0] run function mugos:npc/loot_next
execute store result score #xp mu run data get storage mugos:npc loot.XpLevel 7
execute if score #xp mu matches 101.. run scoreboard players set #xp mu 100
execute if score #xp mu matches 1.. summon minecraft:experience_orb store result entity @s Value short 1 run scoreboard players get #xp mu
