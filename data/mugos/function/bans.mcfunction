execute if score #active mu matches 1 run return run function mugos:live
data modify storage mugos:ui view.banApple set value "✓ Serbest"
execute if score #banApple mu matches 1 run data modify storage mugos:ui view.banApple set value "✖ Yasak"
data modify storage mugos:ui view.banTotem set value "✓ Serbest"
execute if score #banTotem mu matches 1 run data modify storage mugos:ui view.banTotem set value "✖ Yasak"
data modify storage mugos:ui view.banPotion set value "✓ Serbest"
execute if score #banPotion mu matches 1 run data modify storage mugos:ui view.banPotion set value "✖ Yasak"
data modify storage mugos:ui view.banStew set value "✓ Serbest"
execute if score #banStew mu matches 1 run data modify storage mugos:ui view.banStew set value "✖ Yasak"
data modify storage mugos:ui view.banTrade set value "✓ Serbest"
execute if score #banTrade mu matches 1 run data modify storage mugos:ui view.banTrade set value "✖ Yasak"
data modify storage mugos:ui view.banMace set value "✓ Serbest"
execute if score #banMace mu matches 1 run data modify storage mugos:ui view.banMace set value "✖ Yasak"
function mugos:ui/bans with storage mugos:ui view
