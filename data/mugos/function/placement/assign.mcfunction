$data modify storage mugos:gen pick.pos set from storage mugos:gen pool[$(index)]
$data modify storage mugos:gen pick.pos.team set value $(team)
$data remove storage mugos:gen pool[$(index)]
function mugos:placement/teleport with storage mugos:gen pick.pos
