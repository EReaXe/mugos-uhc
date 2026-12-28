# Yaprakları sayma. Kısa geçişlerde yüzeye dönmek sayacı sıfırlar.
execute as @a[tag=mu_alive] at @s if dimension minecraft:overworld positioned over motion_blocking_no_leaves run function mugos:tournament/depth
execute as @e[type=minecraft:mannequin,tag=mu_npc] at @s if dimension minecraft:the_nether run function mugos:tournament/penalty
execute as @e[type=minecraft:mannequin,tag=mu_npc] at @s if dimension minecraft:overworld positioned over motion_blocking_no_leaves run function mugos:tournament/depth
execute if score #sec mu >= #limitSec mu run effect give @a[tag=mu_alive] minecraft:glowing 3 0 true
execute if score #sec mu >= #limitSec mu run effect give @e[type=minecraft:mannequin,tag=mu_npc] minecraft:glowing 3 0 true
