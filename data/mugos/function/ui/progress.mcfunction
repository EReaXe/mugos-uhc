function mugos:ui/area_text
execute store result storage mugos:ui view.done int 1 run scoreboard players get #done mu
execute store result storage mugos:ui view.total int 1 run scoreboard players get #total mu
data modify storage mugos:ui view.s1 set value "Lobi kurulmadı"
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.s1 set value "Lobi hazır"
data modify storage mugos:ui view.s2 set value "Bekleyen başlatma yok"
execute if score #pending mu matches 1 run data modify storage mugos:ui view.s2 set value "Kadro tamamlanınca başlatılacak"
execute if score #armed mu matches 1 run data modify storage mugos:ui view.s2 set value "Harita hazır olunca maç başlayacak. Ayarlar kilitli."
function mugos:ui/status with storage mugos:ui view
