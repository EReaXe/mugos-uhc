scoreboard players operation #vt mu = @s mu_team
function mugos:stats/where
execute if score #byPlayer mu matches 1 on attacker if entity @s[type=minecraft:player] unless score @s mu_team = #vt mu run function mugos:stats/credit
execute store result storage mugos:npc arg.id int 1 run scoreboard players get @s mu_id
execute store result storage mugos:npc arg.team int 1 run scoreboard players get @s mu_team
function mugos:npc/end with storage mugos:npc arg
