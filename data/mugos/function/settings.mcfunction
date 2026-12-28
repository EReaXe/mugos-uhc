execute if score #active mu matches 1 run return run function mugos:live
function mugos:config/scale
function mugos:ui/checks
execute store result storage mugos:ui view.pvp int 1 run scoreboard players get #pvp mu
function mugos:ui/flag {k:"mode",s:"auto"}
function mugos:ui/settings with storage mugos:ui view
