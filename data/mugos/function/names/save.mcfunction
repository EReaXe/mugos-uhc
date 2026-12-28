execute unless entity @s[tag=mu_admin] run return 0
execute if score #active mu matches 1 run return 0
execute if score #armed mu matches 1 run return 0
execute unless score @s mu_edit matches 1..12 run return 0
$data modify storage mugos:names input set value $(entry)
execute store result score #slot mu run data get storage mugos:names input.team
execute unless score @s mu_edit = #slot mu run return run function mugos:names/list with storage mugos:ui view
execute store result score #len mu run data get storage mugos:names input.text
execute unless score #len mu matches 1..12 run return run function mugos:names/invalid
data modify storage mugos:names scan set from storage mugos:names input.text
scoreboard players set #valid mu 1
scoreboard players set #visible mu 0
function mugos:names/check
execute unless score #valid mu matches 1 run return run function mugos:names/invalid
execute unless score #visible mu matches 1 run return run function mugos:names/invalid
function mugos:names/apply with storage mugos:names input
