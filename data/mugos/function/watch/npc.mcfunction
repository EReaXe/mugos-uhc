$execute unless entity @e[type=minecraft:mannequin,tag=mu_npc,team=$(team),distance=0..] run tp @s @e[type=minecraft:mannequin,tag=mu_npc,team=$(team),limit=1]
tag @s add mu_camera
$spectate @e[type=minecraft:mannequin,tag=mu_npc,team=$(team),limit=1] @s
