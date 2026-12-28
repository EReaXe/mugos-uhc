$execute if score #$(team) mu matches 0 run return run function mugos:watch/free
$execute unless entity @a[team=$(team),tag=mu_alive] if entity @e[type=minecraft:mannequin,tag=mu_npc,team=$(team)] run return run function mugos:watch/npc {team:"$(team)"}
$execute unless entity @a[team=$(team),tag=mu_alive] run return run function mugos:watch/wait
$execute unless entity @a[team=$(team),tag=mu_alive,distance=0..] run tp @s @a[team=$(team),tag=mu_alive,limit=1]
tag @s add mu_camera
$spectate @a[team=$(team),tag=mu_alive,limit=1] @s
