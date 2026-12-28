$team modify mu$(team) displayName {text:"$(text)"}
$team modify mu$(team) prefix {text:"[$(text)] "}
$data modify storage mugos:ui view.t$(team) set value "$(text)"
function mugos:names/list with storage mugos:ui view
