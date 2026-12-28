execute unless score #active mu matches 1 run return 0
scoreboard players set #combat mu 1
gamerule pvp true
title @a title {text:"PvP açık!",color:"red"}
execute if score #friendly mu matches 1 run team modify mu1 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu2 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu3 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu4 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu5 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu6 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu7 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu8 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu9 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu10 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu11 friendlyFire true
execute if score #friendly mu matches 1 run team modify mu12 friendlyFire true
execute if score #friendly mu matches 1 run tellraw @a {text:"Takım içi hasar da açıldı. Kasıtlı takım öldürme yasaktır.",color:"yellow"}
