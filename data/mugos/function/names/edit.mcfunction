execute unless score @s mu_edit matches 1..12 run return run function mugos:names/list with storage mugos:ui view
execute store result storage mugos:names session.team int 1 run scoreboard players get @s mu_edit
function mugos:names/new with storage mugos:names session
