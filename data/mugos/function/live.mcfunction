execute unless score #active mu matches 1 run return run function mugos:admin
function mugos:ui/match
data modify storage mugos:ui view.pvpbtn set value "PvP’yi aç"
data modify storage mugos:ui view.pvpgo set value 240
data modify storage mugos:ui view.mcpvpbtn set value "red"
execute if score #combat mu matches 1 run data modify storage mugos:ui view.pvpbtn set value "PvP’yi kapat"
execute if score #combat mu matches 1 run data modify storage mugos:ui view.pvpgo set value 241
execute if score #combat mu matches 1 run data modify storage mugos:ui view.mcpvpbtn set value "green"
data modify storage mugos:ui view.shbtn set value "Daralmayı başlat"
data modify storage mugos:ui view.shgo set value 242
data modify storage mugos:ui view.mcshbtn set value "yellow"
execute if score #shrinking mu matches 1 run data modify storage mugos:ui view.shbtn set value "Sınır daralıyor"
execute if score #shrinking mu matches 1 run data modify storage mugos:ui view.shgo set value 4
execute if score #shrinking mu matches 1 run data modify storage mugos:ui view.mcshbtn set value "dark_gray"
function mugos:ui/live with storage mugos:ui view
