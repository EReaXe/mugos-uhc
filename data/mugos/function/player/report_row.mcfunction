execute unless score @s mu_id matches 1.. run scoreboard players add #uid mu 1
execute unless score @s mu_id matches 1.. run scoreboard players operation @s mu_id = #uid mu
scoreboard players set #code mu 100000
scoreboard players operation #code mu += @s mu_id
execute store result storage mugos:ui rep.code int 1 run scoreboard players get #code mu
tag @s add mu_ui_name
execute summon minecraft:text_display run function mugos:ui/name
tag @s remove mu_ui_name
function mugos:player/report_add with storage mugos:ui rep
data modify storage mugos:ui rep.list[-1].label.extra set from storage mugos:ui view.name.extra
