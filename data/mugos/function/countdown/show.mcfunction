scoreboard players operation #seconds mu = #countdown mu
scoreboard players set #ticksPerSec mu 20
scoreboard players operation #seconds mu /= #ticksPerSec mu
title @a subtitle {text:"Maç başlıyor",color:"white"}
execute if score #seconds mu matches 4.. run title @a title {score:{name:"#seconds",objective:"mu"},color:"gold",bold:true}
execute if score #seconds mu matches ..3 run title @a title {score:{name:"#seconds",objective:"mu"},color:"red",bold:true}
execute as @a at @s if score #seconds mu matches 4.. run playsound minecraft:block.note_block.hat master @s ~ ~ ~ 1 1.2
execute as @a at @s if score #seconds mu matches ..3 run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.4
