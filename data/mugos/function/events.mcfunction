execute if score #sec mu = #shield mu run function mugos:messages/shield
scoreboard players operation #until mu = #pvpSec mu
scoreboard players operation #until mu -= #sec mu
execute if score #combat mu matches 0 if score #until mu matches 300 run function mugos:messages/p5
execute if score #combat mu matches 0 if score #until mu matches 60 run function mugos:messages/p1
execute if score #combat mu matches 0 if score #until mu matches 1..10 run title @a title [{text:"PvP  ",color:"gold"},{score:{name:"#until",objective:"mu"}}]
execute if score #until mu matches 0 if score #combat mu matches 0 run function mugos:pvp_on
scoreboard players operation #until mu = #delaySec mu
scoreboard players operation #until mu -= #sec mu
execute if score #shrinking mu matches 0 if score #until mu matches 300 run function mugos:messages/b5
execute if score #shrinking mu matches 0 if score #until mu matches 60 run function mugos:messages/b1
execute if score #until mu matches 0 run function mugos:shrink
scoreboard players operation #until mu = #meetupSec mu
scoreboard players operation #until mu -= #sec mu
execute if score #until mu matches 600 run function mugos:messages/m10
execute if score #until mu matches 300 run function mugos:messages/m5
execute if score #until mu matches 60 run function mugos:messages/m1
execute if score #until mu matches 0 run function mugos:messages/meet
execute if score #until mu matches 0 run scoreboard players set #meet mu 1
execute if score #sec mu = #midSec mu run function mugos:tournament/late with storage mugos:game settings
execute if score #sec mu = #suddenSec mu run function mugos:tournament/sudden with storage mugos:game settings
scoreboard players operation #until mu = #limitSec mu
scoreboard players operation #until mu -= #sec mu
execute if score #until mu matches 60 run function mugos:messages/last
execute if score #until mu matches 1..10 run title @a title [{text:"Final  ",color:"red"},{score:{name:"#until",objective:"mu"}}]
execute if score #until mu matches 0 run function mugos:tournament/final
