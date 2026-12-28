execute store result storage mugos:ui pub.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui pub.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui pub.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:ui pub.delay int 1 run scoreboard players get #delay mu
execute store result storage mugos:ui pub.meetup int 1 run scoreboard players get #meetup mu
execute store result storage mugos:ui pub.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui pub.width int 1 run scoreboard players get #width mu
execute store result storage mugos:ui pub.final int 1 run scoreboard players get #final mu
execute store result storage mugos:ui pub.shield int 1 run scoreboard players get #shield mu
data modify storage mugos:ui pub.nether set value "kapalı"
execute if score #nether mu matches 1 run data modify storage mugos:ui pub.nether set value "açık"
data modify storage mugos:ui pub.friendly set value "kapalı"
execute if score #friendly mu matches 1 run data modify storage mugos:ui pub.friendly set value "açık"
data modify storage mugos:ui pub.banApple set value "serbest"
execute if score #banApple mu matches 1 run data modify storage mugos:ui pub.banApple set value "yasak"
data modify storage mugos:ui pub.banTotem set value "serbest"
execute if score #banTotem mu matches 1 run data modify storage mugos:ui pub.banTotem set value "yasak"
data modify storage mugos:ui pub.banPotion set value "serbest"
execute if score #banPotion mu matches 1 run data modify storage mugos:ui pub.banPotion set value "yasak"
data modify storage mugos:ui pub.banStew set value "serbest"
execute if score #banStew mu matches 1 run data modify storage mugos:ui pub.banStew set value "yasak"
data modify storage mugos:ui pub.banTrade set value "serbest"
execute if score #banTrade mu matches 1 run data modify storage mugos:ui pub.banTrade set value "yasak"
data modify storage mugos:ui pub.banMace set value "serbest"
execute if score #banMace mu matches 1 run data modify storage mugos:ui pub.banMace set value "yasak"
function mugos:player/config_show with storage mugos:ui pub
