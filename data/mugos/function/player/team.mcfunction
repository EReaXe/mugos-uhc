execute unless score #active mu matches 1 run return run function mugos:player/nomatch
execute unless score @s mu_round = #round mu run return run function mugos:player/notice {mctext:"yellow",text:"Bu maçta bir takımda değilsin."}
function mugos:player/kills
data modify storage mugos:ui pteam set value {rows:[{text:""}]}
execute store result storage mugos:ui pteam.kills int 1 run scoreboard players get #tk mu
data modify storage mugos:game pq set from storage mugos:game roster
execute if data storage mugos:game pq[0] run function mugos:player/team_next with storage mugos:game pq[0]
function mugos:player/team_show with storage mugos:ui pteam
