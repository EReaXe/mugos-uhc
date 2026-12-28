scoreboard players operation @s mu_target = @s mu_menu
scoreboard players remove @s mu_target 100000
function mugos:ui/staff_find
execute unless entity @a[tag=mu_picked] run return run function mugos:ui/staff
tag @a[tag=mu_picked] add mu_ui_name
execute at @s summon minecraft:text_display run function mugos:ui/name
tag @a remove mu_ui_name
execute if entity @s[tag=mu_picked] run return run function mugos:ui/staff_self with storage mugos:ui view
execute if entity @a[tag=mu_picked,tag=mu_admin] run return run function mugos:ui/staff_revoke with storage mugos:ui view
function mugos:ui/staff_grant with storage mugos:ui view
