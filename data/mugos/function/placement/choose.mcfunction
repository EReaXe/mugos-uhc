$data modify storage mugos:gen pick.team set value $(team)
execute store result storage mugos:gen pick.max int 1 run scoreboard players get #maxIndex mu
function mugos:placement/random with storage mugos:gen pick
scoreboard players remove #maxIndex mu 1
