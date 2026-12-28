execute if score #active mu matches 1 run return run function mugos:live
$scoreboard players set #choice mu $(team)
execute if score #choice mu > #teams mu run return run function mugos:ui/invalid
$execute if score #choice mu matches 1.. run team join mu$(team) @a[scores={mu_id=$(id)}]
$execute unless score #choice mu matches -1 run tag @a[scores={mu_id=$(id)}] add mu_play
$execute if score #choice mu matches -1 run tag @a[scores={mu_id=$(id)}] remove mu_play
$execute if score #choice mu matches ..-1 run team leave @a[scores={mu_id=$(id)}]
function mugos:roster
