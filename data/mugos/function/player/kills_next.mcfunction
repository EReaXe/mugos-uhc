$execute if score #pt mu matches $(team) run scoreboard players operation #tk mu += #$(id) mu_kill
data remove storage mugos:game pq[0]
execute if data storage mugos:game pq[0] run function mugos:player/kills_next with storage mugos:game pq[0]
