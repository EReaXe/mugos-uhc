data modify storage mugos:game queue set from storage mugos:game roster
execute if data storage mugos:game queue[0] run function mugos:npc/scan_next
execute store result score #seen mu if entity @a[tag=mu_alive]
