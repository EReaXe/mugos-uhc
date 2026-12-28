$data modify storage mugos:names session.old set from storage mugos:ui view.t$(team)
$data modify storage mugos:names session.team set value $(team)
data modify storage mugos:names session.field set value "$(value)"
function mugos:names/type with storage mugos:names session
