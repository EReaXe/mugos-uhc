$data modify storage mugos:ui view.$(k) set value "Serbest"
$data modify storage mugos:ui view.mc$(k) set value "green"
$execute if score #$(k) mu matches 1 run data modify storage mugos:ui view.$(k) set value "Yasak"
$execute if score #$(k) mu matches 1 run data modify storage mugos:ui view.mc$(k) set value "red"
