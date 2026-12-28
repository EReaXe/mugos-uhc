summon minecraft:item ~ ~1 ~ {Item:{id:"minecraft:stone",count:1},PickupDelay:20s,Tags:["mu_drop"]}
data modify entity @e[type=minecraft:item,tag=mu_drop,distance=..3,limit=1] Item set from storage mugos:npc loot.Inventory[0]
tag @e[type=minecraft:item,tag=mu_drop,distance=..3] remove mu_drop
