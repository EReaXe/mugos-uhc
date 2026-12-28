$execute if score #cell$(i) mu matches 1 run return 0
execute unless block ~0 ~-1 ~ #mugos:ground run return 0
execute unless block ~0 ~ ~ #mugos:space run return 0
execute unless block ~0 ~1 ~ minecraft:air run return 0
execute unless block ~1 ~-1 ~ #mugos:ground run return 0
execute unless block ~1 ~ ~ #mugos:space run return 0
execute unless block ~1 ~1 ~ minecraft:air run return 0
execute unless block ~-1 ~-1 ~0 #mugos:ground run return 0
execute unless block ~2 ~-1 ~0 #mugos:ground run return 0
execute unless block ~0 ~-1 ~-1 #mugos:ground run return 0
execute unless block ~1 ~-1 ~-1 #mugos:ground run return 0
execute unless block ~0 ~-1 ~1 #mugos:ground run return 0
execute unless block ~1 ~-1 ~1 #mugos:ground run return 0
execute summon minecraft:marker run function mugos:placement/height
execute unless score #ay mu matches 55..138 run return 0
$scoreboard players set #cell$(i) mu 1
execute store result storage mugos:gen point.x int 1 run scoreboard players get #px mu
execute store result storage mugos:gen point.z int 1 run scoreboard players get #pz mu
execute store result storage mugos:gen point.y int 1 run scoreboard players get #ay mu
data modify storage mugos:gen sites append from storage mugos:gen point
scoreboard players add #sites mu 1
