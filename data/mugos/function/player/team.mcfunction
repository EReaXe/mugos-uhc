execute unless score #active mu matches 1 run return run tellraw @s {text:"Maç henüz başlamadı.",color:"yellow"}
execute unless score @s mu_round = #round mu run return run tellraw @s {text:"Bu maçta bir takımda değilsiniz.",color:"yellow"}
scoreboard players operation #pt mu = @s mu_team
tellraw @s {text:"Takımın",color:"gold",bold:true}
data modify storage mugos:game pq set from storage mugos:game roster
function mugos:player/team_next with storage mugos:game pq[0]
