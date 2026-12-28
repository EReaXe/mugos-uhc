execute unless score #active mu matches 1 run return run tellraw @s {text:"Maç henüz başlamadı.",color:"yellow"}
execute unless score @s mu_round = #round mu run return run tellraw @s {text:"Bu maçta bir takımda değilsiniz.",color:"yellow"}
scoreboard players operation #pt mu = @s mu_team
scoreboard players set #tk mu 0
data modify storage mugos:game pq set from storage mugos:game roster
function mugos:player/kills_next with storage mugos:game pq[0]
tellraw @s [{text:"Öldürmelerin  ",color:"gray"},{score:{name:"@s",objective:"mu_kill"},color:"white"},{text:"   Takım  ",color:"gray"},{score:{name:"#tk",objective:"mu"},color:"white"}]
