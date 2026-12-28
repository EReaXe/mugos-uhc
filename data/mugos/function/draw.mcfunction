execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
scoreboard players operation #needed mu = #teams mu
scoreboard players operation #needed mu *= #players mu
execute store result score #online mu if entity @a[tag=mu_play]
execute unless score #online mu = #needed mu run return run function mugos:ui/error_count
team leave @a[tag=mu_play]
tag @a remove mu_pool
tag @a[tag=mu_play] add mu_pool
execute store result storage mugos:game settings.players int 1 run scoreboard players get #players mu
function mugos:randomize with storage mugos:game settings
function mugos:roster
