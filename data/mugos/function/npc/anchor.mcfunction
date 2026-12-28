function mugos:npc/chunk
execute if score #nx2 mu = @s mu_cx if score #nz2 mu = @s mu_cz run return 0
function mugos:npc/unload
execute store success score #own mu run forceload add ~ ~
execute if score #own mu matches 1 run tag @s add mu_own
scoreboard players operation @s mu_cx = #nx2 mu
scoreboard players operation @s mu_cz = #nz2 mu
