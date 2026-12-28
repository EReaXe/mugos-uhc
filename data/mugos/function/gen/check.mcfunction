$execute unless loaded $(x) 64 $(z) run return 0
scoreboard players set #wait mu 0
$execute positioned $(x) 64 $(z) positioned ~8 ~ ~8 run function mugos:placement/scan with storage mugos:gen queue[0]
scoreboard players add #done mu 1
function mugos:gen/release with storage mugos:gen queue[0]
execute if data storage mugos:gen queue[0] run function mugos:gen/check with storage mugos:gen queue[0]
