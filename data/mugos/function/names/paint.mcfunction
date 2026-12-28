$data modify storage mugos:names session.previous set from storage mugos:ui view.c$(team)
$execute if data storage mugos:ui view{c1:"$(color)"} run data modify storage mugos:names session.other set value 1
$execute if data storage mugos:ui view{c1:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c2:"$(color)"} run data modify storage mugos:names session.other set value 2
$execute if data storage mugos:ui view{c2:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c3:"$(color)"} run data modify storage mugos:names session.other set value 3
$execute if data storage mugos:ui view{c3:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c4:"$(color)"} run data modify storage mugos:names session.other set value 4
$execute if data storage mugos:ui view{c4:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c5:"$(color)"} run data modify storage mugos:names session.other set value 5
$execute if data storage mugos:ui view{c5:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c6:"$(color)"} run data modify storage mugos:names session.other set value 6
$execute if data storage mugos:ui view{c6:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c7:"$(color)"} run data modify storage mugos:names session.other set value 7
$execute if data storage mugos:ui view{c7:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c8:"$(color)"} run data modify storage mugos:names session.other set value 8
$execute if data storage mugos:ui view{c8:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c9:"$(color)"} run data modify storage mugos:names session.other set value 9
$execute if data storage mugos:ui view{c9:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c10:"$(color)"} run data modify storage mugos:names session.other set value 10
$execute if data storage mugos:ui view{c10:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c11:"$(color)"} run data modify storage mugos:names session.other set value 11
$execute if data storage mugos:ui view{c11:"$(color)"} run function mugos:names/swap with storage mugos:names session
$execute if data storage mugos:ui view{c12:"$(color)"} run data modify storage mugos:names session.other set value 12
$execute if data storage mugos:ui view{c12:"$(color)"} run function mugos:names/swap with storage mugos:names session
$team modify mu$(team) color $(color)
$data modify storage mugos:ui view.c$(team) set value "$(color)"
function mugos:names/list with storage mugos:ui view
