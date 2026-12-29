execute if score #active mu matches 1 run return run function mugos:live
function mugos:ui/flag {k:"nether",s:"nether"}
function mugos:ui/flag {k:"locator",s:"locator"}
function mugos:ui/flag {k:"hud",s:"hud"}
function mugos:ui/flag {k:"sidebar",s:"sidebar"}
function mugos:ui/flag {k:"boss",s:"boss"}
function mugos:ui/flag {k:"death",s:"death"}
function mugos:ui/flag {k:"adv",s:"adv"}
data modify storage mugos:ui view.difftext set value "Zor"
execute if score #difficulty mu matches 1 run data modify storage mugos:ui view.difftext set value "Kolay"
execute if score #difficulty mu matches 2 run data modify storage mugos:ui view.difftext set value "Normal"
function mugos:ui/rules with storage mugos:ui view
