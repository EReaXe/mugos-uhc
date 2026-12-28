execute if score #countdown mu matches 1.. run return 0
execute if score #active mu matches 1 run return run function mugos:live
execute unless score #lobby mu matches 1 run return run function mugos:ui/need_lobby
scoreboard players operation #needed mu = #teams mu
scoreboard players operation #needed mu *= #players mu
execute store result score #online mu if entity @a[tag=mu_play]
execute if score #online mu < #needed mu run return run function mugos:tournament/wait
execute if score #online mu > #needed mu run return run function mugos:ui/error_count
execute if score #final mu > #width mu run return run function mugos:ui/error_width
execute store result score #mu1 mu if entity @a[tag=mu_play,team=mu1]
execute if score #teams mu matches 1.. unless score #mu1 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu2 mu if entity @a[tag=mu_play,team=mu2]
execute if score #teams mu matches 2.. unless score #mu2 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu3 mu if entity @a[tag=mu_play,team=mu3]
execute if score #teams mu matches 3.. unless score #mu3 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu4 mu if entity @a[tag=mu_play,team=mu4]
execute if score #teams mu matches 4.. unless score #mu4 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu5 mu if entity @a[tag=mu_play,team=mu5]
execute if score #teams mu matches 5.. unless score #mu5 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu6 mu if entity @a[tag=mu_play,team=mu6]
execute if score #teams mu matches 6.. unless score #mu6 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu7 mu if entity @a[tag=mu_play,team=mu7]
execute if score #teams mu matches 7.. unless score #mu7 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu8 mu if entity @a[tag=mu_play,team=mu8]
execute if score #teams mu matches 8.. unless score #mu8 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu9 mu if entity @a[tag=mu_play,team=mu9]
execute if score #teams mu matches 9.. unless score #mu9 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu10 mu if entity @a[tag=mu_play,team=mu10]
execute if score #teams mu matches 10.. unless score #mu10 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu11 mu if entity @a[tag=mu_play,team=mu11]
execute if score #teams mu matches 11.. unless score #mu11 mu = #players mu run return run function mugos:tournament/wait
execute store result score #mu12 mu if entity @a[tag=mu_play,team=mu12]
execute if score #teams mu matches 12.. unless score #mu12 mu = #players mu run return run function mugos:tournament/wait
execute unless score #teams mu matches 1.. run scoreboard players set #mu1 mu 0
execute unless score #teams mu matches 2.. run scoreboard players set #mu2 mu 0
execute unless score #teams mu matches 3.. run scoreboard players set #mu3 mu 0
execute unless score #teams mu matches 4.. run scoreboard players set #mu4 mu 0
execute unless score #teams mu matches 5.. run scoreboard players set #mu5 mu 0
execute unless score #teams mu matches 6.. run scoreboard players set #mu6 mu 0
execute unless score #teams mu matches 7.. run scoreboard players set #mu7 mu 0
execute unless score #teams mu matches 8.. run scoreboard players set #mu8 mu 0
execute unless score #teams mu matches 9.. run scoreboard players set #mu9 mu 0
execute unless score #teams mu matches 10.. run scoreboard players set #mu10 mu 0
execute unless score #teams mu matches 11.. run scoreboard players set #mu11 mu 0
execute unless score #teams mu matches 12.. run scoreboard players set #mu12 mu 0
scoreboard players set #pending mu 0
scoreboard players set #ok mu 1
execute as @a[tag=mu_play] at @s unless dimension minecraft:overworld run scoreboard players set #ok mu 0
execute unless score #ok mu matches 1 run return run function mugos:ui/error_world
function mugos:config/derive
scoreboard players operation #lastTen mu = #limit mu
scoreboard players remove #lastTen mu 10
execute if score #delay mu >= #lastTen mu run return run tellraw @a[tag=mu_admin] {text:"Daralma, maçın son 10 dakikasından önce başlamalı.",color:"red"}
execute if score #meetup mu >= #limit mu run return run tellraw @a[tag=mu_admin] {text:"Meetup, maç bitmeden önce olmalı.",color:"red"}
execute if score #pvp mu >= #limit mu run return run tellraw @a[tag=mu_admin] {text:"PvP, maç bitmeden önce açılmalı.",color:"red"}
execute if score #width mu <= #mid mu run return run tellraw @a[tag=mu_admin] {text:"İlk genişlik, son 10 dakika genişliğinden büyük olmalı.",color:"red"}
execute if score #final mu > #late mu run return run tellraw @a[tag=mu_admin] {text:"Bitiş genişliği, ani ölüm genişliğinden büyük olamaz.",color:"red"}
execute if score #late mu > #mid mu run return run tellraw @a[tag=mu_admin] {text:"Ani ölüm genişliği, son 10 dakika genişliğinden büyük olamaz.",color:"red"}
function mugos:gen/validate
execute unless score #ready mu matches 1 run return run function mugos:gen/arm
execute unless score #launch mu matches 1 run return run function mugos:countdown/start
scoreboard players set #sixty mu 60
scoreboard players operation #pvpSec mu = #pvp mu
scoreboard players operation #pvpSec mu *= #sixty mu
scoreboard players operation #delaySec mu = #delay mu
scoreboard players operation #delaySec mu *= #sixty mu
scoreboard players operation #durationSec mu = #duration mu
scoreboard players operation #durationSec mu *= #sixty mu
function mugos:tournament/plan
execute store result storage mugos:game settings.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:game settings.players int 1 run scoreboard players get #players mu
execute store result storage mugos:game settings.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:game settings.delay int 1 run scoreboard players get #delay mu
execute store result storage mugos:game settings.duration int 1 run scoreboard players get #duration mu
execute store result storage mugos:game settings.shield int 1 run scoreboard players get #shield mu
execute store result storage mugos:game settings.width int 1 run scoreboard players get #width mu
execute store result storage mugos:game settings.final int 1 run scoreboard players get #final mu
execute store result storage mugos:game settings.x int 1 run scoreboard players get #x mu
execute store result storage mugos:game settings.z int 1 run scoreboard players get #z mu
execute store result storage mugos:game settings.gap int 1 run scoreboard players get #gap mu
execute store result storage mugos:game settings.buffer int 1 run scoreboard players get #buffer mu
execute store result storage mugos:game settings.difficulty int 1 run scoreboard players get #difficulty mu
execute store result storage mugos:game settings.range int 0.45 run scoreboard players get #width mu
execute store result storage mugos:game settings.durationSec int 1 run scoreboard players get #durationSec mu
execute in minecraft:overworld run function mugos:begin with storage mugos:game settings
