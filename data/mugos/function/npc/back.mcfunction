$scoreboard players set #$(id) mu_npc 0
$scoreboard players set #$(id) mu_away 0
$execute as @a[tag=mu_alive,scores={mu_id=$(id)},limit=1] run function mugos:npc/resume {id:$(id)}
$execute as @e[type=minecraft:mannequin,tag=mu_npc,scores={mu_id=$(id)}] at @s run function mugos:npc/remove
function mugos:messages/returned
