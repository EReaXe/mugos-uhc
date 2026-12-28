advancement revoke @s only mugos:hurt
execute unless score #active mu matches 1 run return 0
execute unless score @s mu_round = #round mu run return 0
scoreboard players operation #d mu = @s mu_taken
scoreboard players operation #d mu -= @s mu_tlast
scoreboard players operation @s mu_tlast = @s mu_taken
scoreboard players operation #most mu = @s mu_real
scoreboard players operation #most mu += @s mu_abs
scoreboard players operation #most mu /= #ten mu
scoreboard players operation #d mu < #most mu
scoreboard players operation @s mu_got += #d mu
scoreboard players operation #vt mu = @s mu_team
execute on attacker if entity @s[type=minecraft:player] if score @s mu_round = #round mu unless score @s mu_team = #vt mu run scoreboard players operation @s mu_dealt += #d mu
