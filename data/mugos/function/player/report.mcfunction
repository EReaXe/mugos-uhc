scoreboard players reset @s mu_rep
data modify storage mugos:ui rep.list set value []
tag @s add mu_sender
execute as @a[tag=!mu_sender] at @s run function mugos:player/report_row
tag @s remove mu_sender
execute unless data storage mugos:ui rep.list[0] run return run function mugos:player/notice {mctext:"yellow",text:"Şikâyet edilebilecek çevrimiçi oyuncu yok."}
function mugos:player/report_list with storage mugos:ui rep
