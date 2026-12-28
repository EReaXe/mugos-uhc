execute if score #armed mu matches 1 run return run function mugos:ui/progress
scoreboard players operation @s mu_target = @s mu_pick
execute store result storage mugos:ui view.id int 1 run scoreboard players get @s mu_target
function mugos:ui/select with storage mugos:ui view
