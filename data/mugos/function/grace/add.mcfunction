execute unless score @s mu_id matches 1.. run scoreboard players add #uid mu 1
execute unless score @s mu_id matches 1.. run scoreboard players operation @s mu_id = #uid mu
data modify storage mugos:game grace set value {id:0,team:0,slot:0}
execute store result storage mugos:game grace.id int 1 run scoreboard players get @s mu_id
execute if entity @s[team=mu1] run function mugos:grace/team {team:1}
execute if entity @s[team=mu2] run function mugos:grace/team {team:2}
execute if entity @s[team=mu3] run function mugos:grace/team {team:3}
execute if entity @s[team=mu4] run function mugos:grace/team {team:4}
execute if entity @s[team=mu5] run function mugos:grace/team {team:5}
execute if entity @s[team=mu6] run function mugos:grace/team {team:6}
execute if entity @s[team=mu7] run function mugos:grace/team {team:7}
execute if entity @s[team=mu8] run function mugos:grace/team {team:8}
execute if entity @s[team=mu9] run function mugos:grace/team {team:9}
execute if entity @s[team=mu10] run function mugos:grace/team {team:10}
execute if entity @s[team=mu11] run function mugos:grace/team {team:11}
execute if entity @s[team=mu12] run function mugos:grace/team {team:12}
tag @s add mu_ui_name
execute summon minecraft:text_display run function mugos:ui/name
tag @s remove mu_ui_name
data modify storage mugos:game grace.name set from storage mugos:ui view.name
data modify storage mugos:game grace.player set from storage mugos:ui view.name.extra[0].insertion
data modify storage mugos:game roster append from storage mugos:game grace
function mugos:grace/clean with storage mugos:game grace
