execute if score @s mu_depth matches -30 run tellraw @s {text:"Yüzeye çık! Parlamaya son 30 saniye.",color:"gold"}
execute unless score @s mu_depth matches -10..-1 run return 0
scoreboard players set #warning mu 0
scoreboard players operation #warning mu -= @s mu_depth
title @s times 0 20 0
title @s title [{text:"Yüzeye çık! ",color:"red"},{score:{name:"#warning",objective:"mu"},color:"gold"}]
