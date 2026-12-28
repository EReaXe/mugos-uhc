execute unless score #active mu matches 1 run return 0
execute as @a[tag=mu_alive] run function mugos:npc/snap
function mugos:stats/sync
function mugos:result/decide
execute if score #cand mu matches 2.. run return 0
execute if score #win mu matches 0 run title @a title {text:"Berabere!",color:"gold",bold:true}
execute if score #win mu matches 1 run function mugos:names/winner1 with storage mugos:ui view
execute if score #win mu matches 2 run function mugos:names/winner2 with storage mugos:ui view
execute if score #win mu matches 3 run function mugos:names/winner3 with storage mugos:ui view
execute if score #win mu matches 4 run function mugos:names/winner4 with storage mugos:ui view
execute if score #win mu matches 5 run function mugos:names/winner5 with storage mugos:ui view
execute if score #win mu matches 6 run function mugos:names/winner6 with storage mugos:ui view
execute if score #win mu matches 7 run function mugos:names/winner7 with storage mugos:ui view
execute if score #win mu matches 8 run function mugos:names/winner8 with storage mugos:ui view
execute if score #win mu matches 9 run function mugos:names/winner9 with storage mugos:ui view
execute if score #win mu matches 10 run function mugos:names/winner10 with storage mugos:ui view
execute if score #win mu matches 11 run function mugos:names/winner11 with storage mugos:ui view
execute if score #win mu matches 12 run function mugos:names/winner12 with storage mugos:ui view
function mugos:result/report
gamemode spectator @a[tag=mu_alive]
function mugos:stop
