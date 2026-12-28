execute if score #active mu matches 1 run return run function mugos:live
execute if score #friendly mu matches 1 run data modify storage mugos:ui view.friendly set value "✓"
execute if score #friendly mu matches 0 run data modify storage mugos:ui view.friendly set value "–"
execute if score #nether mu matches 1 run data modify storage mugos:ui view.nether set value "✓"
execute if score #nether mu matches 0 run data modify storage mugos:ui view.nether set value "–"
execute if score #locator mu matches 1 run data modify storage mugos:ui view.locator set value "✓"
execute if score #locator mu matches 0 run data modify storage mugos:ui view.locator set value "–"
execute if score #hud mu matches 1 run data modify storage mugos:ui view.hud set value "✓"
execute if score #hud mu matches 0 run data modify storage mugos:ui view.hud set value "–"
execute if score #death mu matches 1 run data modify storage mugos:ui view.death set value "✓"
execute if score #death mu matches 0 run data modify storage mugos:ui view.death set value "–"
execute if score #adv mu matches 1 run data modify storage mugos:ui view.adv set value "✓"
execute if score #adv mu matches 0 run data modify storage mugos:ui view.adv set value "–"
execute store result storage mugos:ui view.difficulty int 1 run scoreboard players get #difficulty mu
data modify storage mugos:ui view.difftext set value "Zor"
execute if score #difficulty mu matches 1 run data modify storage mugos:ui view.difftext set value "Kolay"
execute if score #difficulty mu matches 2 run data modify storage mugos:ui view.difftext set value "Normal"
function mugos:ui/rules with storage mugos:ui view
