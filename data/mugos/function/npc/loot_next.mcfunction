execute unless data storage mugos:npc loot.Inventory[0].components."minecraft:enchantments"."minecraft:vanishing_curse" run function mugos:npc/drop
data remove storage mugos:npc loot.Inventory[0]
execute if data storage mugos:npc loot.Inventory[0] run function mugos:npc/loot_next
