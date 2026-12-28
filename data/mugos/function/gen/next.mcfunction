execute store result storage mugos:gen pos.x int 16 run scoreboard players get #cx mu
execute store result storage mugos:gen pos.z int 16 run scoreboard players get #cz mu
function mugos:gen/add with storage mugos:gen pos
scoreboard players add #cx mu 1
execute if score #cx mu > #maxx mu run scoreboard players add #cz mu 1
execute if score #cx mu > #maxx mu run scoreboard players operation #cx mu = #minx mu
scoreboard players add #batch mu 1
execute if score #batch mu matches ..15 if score #cz mu <= #maxz mu run function mugos:gen/next
