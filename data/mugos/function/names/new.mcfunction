$data modify storage mugos:names session.old set from storage mugos:ui view.t$(team)
$data modify storage mugos:names session.color set from storage mugos:ui view.c$(team)
data modify storage mugos:names session.field set value "$(value)"
execute if score @s mu_menu matches 192 run return run function mugos:names/type with storage mugos:names session
execute if score @s mu_menu matches 193 run return run function mugos:names/palette with storage mugos:names session
execute if score @s mu_menu matches 277..292 run return run function mugos:names/color
function mugos:names/menu with storage mugos:names session
