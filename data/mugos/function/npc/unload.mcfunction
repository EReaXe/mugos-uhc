execute unless entity @s[tag=mu_own] run return 0
tag @s remove mu_own
execute store result storage mugos:npc chunk.x int 1 run scoreboard players get @s mu_cx
execute store result storage mugos:npc chunk.z int 1 run scoreboard players get @s mu_cz
function mugos:npc/unforce with storage mugos:npc chunk
