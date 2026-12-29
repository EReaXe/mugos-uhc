scoreboard players set #byPlayer mu 0
execute on attacker if entity @s[type=minecraft:player,tag=mu_hitter,tag=mu_alive] run scoreboard players set #byPlayer mu 1
execute unless score #combat mu matches 1 run return run function mugos:npc/undo
execute unless score #byPlayer mu matches 1 run return run function mugos:npc/undo
scoreboard players operation #vt mu = @s mu_team
scoreboard players set #mate mu 0
execute on attacker if entity @s[type=minecraft:player] if score @s mu_team = #vt mu run scoreboard players set #mate mu 1
execute if score #mate mu matches 1 run return run function mugos:npc/undo
function mugos:npc/apply
