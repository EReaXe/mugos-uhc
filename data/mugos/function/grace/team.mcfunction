$scoreboard players set @s mu_team $(team)
$scoreboard players add #slot$(team) mu 1
$data modify storage mugos:game grace.team set value $(team)
$execute store result storage mugos:game grace.slot int 1 run scoreboard players get #slot$(team) mu
