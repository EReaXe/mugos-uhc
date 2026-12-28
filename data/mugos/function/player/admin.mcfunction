execute unless entity @s[tag=mu_admin] run return run function mugos:admin
scoreboard players set @s mu_menu 1
function mugos:ui/route
scoreboard players set @s mu_menu 0
