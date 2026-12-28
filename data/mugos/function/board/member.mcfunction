$scoreboard players operation #bk$(team) mu += #$(id) mu_kill
$scoreboard players operation #hp mu = #$(id) mu_real
scoreboard players add #hp mu 99
scoreboard players operation #hp mu /= #hundred mu
$data modify storage mugos:board m set value {n:$(team),slot:$(slot),player:"$(player)",state:"",color:"white"}
execute store result storage mugos:board m.hp int 1 run scoreboard players get #hp mu
$execute store result storage mugos:board m.k int 1 run scoreboard players get #$(id) mu_kill
$execute if score #$(id) mu_npc matches 1 run data modify storage mugos:board m.state set value "  bağlantı yok"
$scoreboard players set m.$(slot) mu_b$(team) -$(slot)
$execute if score #$(id) mu_away matches -1 run function mugos:board/line_dead with storage mugos:board m
$execute unless score #$(id) mu_away matches -1 run function mugos:board/line_live with storage mugos:board m
data remove storage mugos:game queue[0]
execute if data storage mugos:game queue[0] run function mugos:board/member with storage mugos:game queue[0]
