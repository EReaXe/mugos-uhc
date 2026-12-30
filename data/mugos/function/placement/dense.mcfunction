# Başlangıç konumu chunk merkezi. Örnekleri ve komşu zemin kontrollerini aynı chunk içinde tut.
scoreboard players operation #ax mu -= #eight mu
scoreboard players operation #az mu -= #eight mu
$scoreboard players add #ax mu $(lo)
$scoreboard players add #az mu $(lo)
$execute positioned ~-8 ~ ~-8 positioned ~$(lo) ~ ~$(lo) run function mugos:placement/sample
scoreboard players operation #ax mu += #eight mu
$execute positioned ~-8 ~ ~-8 positioned ~$(hi) ~ ~$(lo) run function mugos:placement/sample
scoreboard players operation #az mu += #eight mu
$execute positioned ~-8 ~ ~-8 positioned ~$(hi) ~ ~$(hi) run function mugos:placement/sample
scoreboard players operation #ax mu -= #eight mu
$execute positioned ~-8 ~ ~-8 positioned ~$(lo) ~ ~$(hi) run function mugos:placement/sample
$scoreboard players remove #ax mu $(lo)
$scoreboard players remove #az mu $(hi)
scoreboard players operation #ax mu += #eight mu
scoreboard players operation #az mu += #eight mu
