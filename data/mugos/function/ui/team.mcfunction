execute unless score @s mu_target matches 1.. run return run function mugos:roster
execute store result storage mugos:ui assign.id int 1 run scoreboard players get @s mu_target
$data modify storage mugos:ui assign.team set value $(team)
function mugos:ui/assign with storage mugos:ui assign
