$scoreboard players operation #hp mu = #$(id) mu_real
scoreboard players add #hp mu 99
scoreboard players operation #hp mu /= #hundred mu
$data modify storage mugos:ui row set value {player:"$(player)",mcrow:"white",state:"",mcstate:"yellow"}
execute store result storage mugos:ui row.hp int 1 run scoreboard players get #hp mu
$execute store result storage mugos:ui row.kills int 1 run scoreboard players get #$(id) mu_kill
$execute if score #$(id) mu_npc matches 1 run data modify storage mugos:ui row.state set value "   bağlantı yok"
$execute if score #$(id) mu_away matches -1 run return run function mugos:player/team_out with storage mugos:ui row
function mugos:player/team_row with storage mugos:ui row
