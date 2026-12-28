execute unless score @s mu_id matches 1.. run scoreboard players add #uid mu 1
execute unless score @s mu_id matches 1.. run scoreboard players operation @s mu_id = #uid mu
execute store result storage mugos:ui view.id int 1 run scoreboard players get @s mu_id
data modify storage mugos:ui view.state set value "– "
execute if entity @s[tag=mu_play] run data modify storage mugos:ui view.state set value "✓ "
tag @s add mu_ui_name
execute summon minecraft:text_display run function mugos:ui/name
tag @s remove mu_ui_name
function mugos:ui/row with storage mugos:ui view
