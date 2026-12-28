execute if score #active mu matches 1 run return run function mugos:alive
$execute unless entity @a[scores={mu_id=$(id)}] run return run function mugos:roster
$tag @a[scores={mu_id=$(id)}] add mu_ui_name
$execute at @a[scores={mu_id=$(id)},limit=1] summon minecraft:text_display run function mugos:ui/name
tag @a remove mu_ui_name
$data modify storage mugos:ui view.id set value $(id)
function mugos:ui/choose with storage mugos:ui view
