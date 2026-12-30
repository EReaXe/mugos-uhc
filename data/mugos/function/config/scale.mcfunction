execute unless score #auto mu matches 1 run return 0
execute unless score #active mu matches 0 run return 0
execute if score #armed mu matches 1 run return 0
execute if score #pending mu matches 1 run return 0
execute store result score #selected mu if entity @a[tag=mu_play]
execute unless score #selected mu matches 2..96 run return 0
scoreboard players set #players mu 2
execute if score #selected mu matches 2 run scoreboard players set #players mu 1
execute if score #selected mu matches 25.. run scoreboard players set #players mu 3
execute if score #selected mu matches 37.. run scoreboard players set #players mu 4
execute if score #selected mu matches 49.. run scoreboard players set #players mu 5
execute if score #selected mu matches 61.. run scoreboard players set #players mu 6
execute if score #selected mu matches 73.. run scoreboard players set #players mu 7
execute if score #selected mu matches 85.. run scoreboard players set #players mu 8
scoreboard players operation #teams mu = #selected mu
scoreboard players operation #teams mu += #players mu
scoreboard players remove #teams mu 1
scoreboard players operation #teams mu /= #players mu
execute if score #teams mu matches ..3 run function mugos:config/tempo {limit:50,pvp:10,delay:18,meetup:37}
execute if score #teams mu matches 4..5 run function mugos:config/tempo {limit:60,pvp:13,delay:23,meetup:47}
execute if score #teams mu matches 6..8 run function mugos:config/tempo {limit:75,pvp:17,delay:29,meetup:58}
execute if score #teams mu matches 9.. run function mugos:config/tempo {limit:90,pvp:20,delay:35,meetup:70}
function mugos:gen/validate
scoreboard players set #hold mu 0
execute if score #ready mu matches 1 if score #sites mu >= #teams mu run scoreboard players set #hold mu 1
scoreboard players operation #capacity mu = #grid mu
scoreboard players operation #capacity mu *= #grid mu
execute if score #gen mu matches 1 if score #width mu = #gw mu if score #capacity mu >= #teams mu run scoreboard players set #hold mu 1
execute if score #hold mu matches 1 run return 0
execute if score #ready mu matches 1 run tellraw @a[tag=mu_admin] {text:"Hazır alan bu takım sayısına yetmiyor. Alanı yeniden hazırlayın.",color:"yellow"}
scoreboard players set #ready mu 0
execute if score #teams mu matches 2 run scoreboard players set #width mu 1000
execute if score #teams mu matches 3 run scoreboard players set #width mu 1000
execute if score #teams mu matches 4 run scoreboard players set #width mu 1200
execute if score #teams mu matches 5 run scoreboard players set #width mu 1300
execute if score #teams mu matches 6 run scoreboard players set #width mu 1500
execute if score #teams mu matches 7 run scoreboard players set #width mu 1600
execute if score #teams mu matches 8 run scoreboard players set #width mu 1700
execute if score #teams mu matches 9 run scoreboard players set #width mu 1800
execute if score #teams mu matches 10 run scoreboard players set #width mu 1900
execute if score #teams mu matches 11 run scoreboard players set #width mu 2000
execute if score #teams mu matches 12 run scoreboard players set #width mu 2000
execute if score #players mu matches 3 run scoreboard players set #width mu 2500
execute if score #players mu matches 4 run scoreboard players set #width mu 2900
execute if score #players mu matches 5 run scoreboard players set #width mu 3200
execute if score #players mu matches 6 run scoreboard players set #width mu 3500
execute if score #players mu matches 7 run scoreboard players set #width mu 3800
execute if score #players mu matches 8 run scoreboard players set #width mu 4000
function mugos:config/spacing
