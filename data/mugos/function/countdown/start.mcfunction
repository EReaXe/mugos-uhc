scoreboard players set #armed mu 1
scoreboard players set #countdown mu 200
scoreboard players set #requireTag mu 0
execute if entity @s[tag=mu_admin] run scoreboard players set #requireTag mu 1
scoreboard players set #console mu 1
execute if entity @s[type=player] run scoreboard players set #console mu 0
scoreboard players add #hostId mu 1
execute if entity @s[type=player] run scoreboard players operation @s mu_hostid = #hostId mu
tag @a remove mu_counted
tag @a[tag=mu_play] add mu_counted
title @a times 0 20 0
function mugos:countdown/show
