advancement revoke @s only mugos:killed
execute unless score #active mu matches 1 run return 0
execute unless entity @s[tag=mu_alive] run return 0
scoreboard players operation #vt mu = @s mu_team
function mugos:stats/where
execute on attacker if entity @s[type=minecraft:player] unless score @s mu_team = #vt mu run function mugos:stats/credit
