function mugos:npc/look with storage mugos:game queue[0]
data remove storage mugos:game queue[0]
execute if data storage mugos:game queue[0] run function mugos:npc/scan_next
