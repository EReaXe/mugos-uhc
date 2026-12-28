scoreboard players set #byPlayer mu 0
execute on attacker if entity @s[type=minecraft:player,tag=mu_hitter] run scoreboard players set #byPlayer mu 1
execute if score #combat mu matches 0 if score #byPlayer mu matches 1 run return run function mugos:npc/undo
scoreboard players operation #vt mu = @s mu_team
scoreboard players set #mate mu 0
execute on attacker if entity @s[type=minecraft:player] if score @s mu_team = #vt mu run scoreboard players set #mate mu 1
execute if score #mate mu matches 1 run return run function mugos:npc/undo
execute if score #lost mu > @s mu_real run scoreboard players operation #lost mu = @s mu_real
scoreboard players operation @s mu_real -= #lost mu
scoreboard players operation #lost mu /= #ten mu
scoreboard players operation @s mu_got += #lost mu
execute if score #byPlayer mu matches 1 on attacker unless score @s mu_team = #vt mu run scoreboard players operation @s mu_dealt += #lost mu
function mugos:npc/status
function mugos:npc/label with storage mugos:npc label
