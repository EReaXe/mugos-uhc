# #tk = kills of the team of @s
scoreboard players operation #pt mu = @s mu_team
scoreboard players set #tk mu 0
data modify storage mugos:game pq set from storage mugos:game roster
execute if data storage mugos:game pq[0] run function mugos:player/kills_next with storage mugos:game pq[0]
