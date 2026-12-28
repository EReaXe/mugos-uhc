$data modify storage mugos:ui view.$(k) set value "Kapalı"
$data modify storage mugos:ui view.mc$(k) set value "red"
$execute if score #$(s) mu matches 1 run data modify storage mugos:ui view.$(k) set value "Açık"
$execute if score #$(s) mu matches 1 run data modify storage mugos:ui view.mc$(k) set value "green"
