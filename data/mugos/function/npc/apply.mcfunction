execute if score #lost mu > @s mu_real run scoreboard players operation #lost mu = @s mu_real
scoreboard players operation @s mu_real -= #lost mu
scoreboard players operation #statLoss mu = #lost mu
scoreboard players operation #statLoss mu /= #ten mu
scoreboard players operation @s mu_got += #statLoss mu
execute if score #byPlayer mu matches 1 on attacker run scoreboard players operation @s mu_dealt += #statLoss mu
function mugos:npc/status
function mugos:npc/label with storage mugos:npc label
