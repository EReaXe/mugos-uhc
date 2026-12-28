$execute if score #pt mu matches $(team) run function mugos:player/team_line with storage mugos:game pq[0]
data remove storage mugos:game pq[0]
execute if data storage mugos:game pq[0] run function mugos:player/team_next with storage mugos:game pq[0]
