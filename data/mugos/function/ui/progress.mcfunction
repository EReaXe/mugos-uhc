function mugos:ui/checks
execute store result storage mugos:ui view.done int 1 run scoreboard players get #done mu
execute store result storage mugos:ui view.total int 1 run scoreboard players get #total mu
data modify storage mugos:ui view.full set value "████████████████████"
scoreboard players operation #bar mu = #pct mu
scoreboard players set #five mu 5
scoreboard players operation #bar mu /= #five mu
execute if score #bar mu matches 21.. run scoreboard players set #bar mu 20
execute store result storage mugos:ui view.bar int 1 run scoreboard players get #bar mu
function mugos:ui/bar with storage mugos:ui view
data modify storage mugos:ui view.s2 set value "Bekleyen başlatma yok."
data modify storage mugos:ui view.mcs2 set value "gray"
execute if score #pending mu matches 1 run data modify storage mugos:ui view.s2 set value "Başlatma bekliyor: kadro tamamlanınca devam eder."
execute if score #armed mu matches 1 run data modify storage mugos:ui view.s2 set value "Harita hazır olunca maç başlayacak. Ayarlar kilitli."
execute if score #countdown mu matches 1.. run data modify storage mugos:ui view.s2 set value "Geri sayım sürüyor."
execute if score #pending mu matches 1 run data modify storage mugos:ui view.mcs2 set value "yellow"
execute if score #armed mu matches 1 run data modify storage mugos:ui view.mcs2 set value "yellow"
execute if score #countdown mu matches 1.. run data modify storage mugos:ui view.mcs2 set value "green"
function mugos:ui/status with storage mugos:ui view
