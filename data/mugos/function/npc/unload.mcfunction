execute unless entity @s[tag=mu_own] run return 0
tag @s remove mu_own
execute store result storage mugos:npc chunk.x int 1 run scoreboard players get @s mu_cx
execute store result storage mugos:npc chunk.z int 1 run scoreboard players get @s mu_cz
function mugos:npc/unforce with storage mugos:npc chunk
scoreboard players operation #ux mu = @s mu_cx
scoreboard players operation #uz mu = @s mu_cz
tag @s add mu_leaving
# Aynı koordinattaki başka bir boyutun yükleme hakkını devralma.
execute as @e[type=minecraft:mannequin,tag=mu_npc,tag=!mu_own,tag=!mu_leaving,distance=0..] if score @s mu_cx = #ux mu if score @s mu_cz = #uz mu at @s run function mugos:npc/claim
tag @s remove mu_leaving
