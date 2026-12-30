# Aynı tikte tek yanıt ver. Sayfa değiştiyse eski seçim veya formu uygulama.
execute unless score @s mu_menu matches 244 unless score @s mu_menu matches 246 run scoreboard players reset @s mu_staff
execute if score @s mu_menu matches 1.. run return run function mugos:ui/route
execute if score @s mu_pick matches 1.. run return run function mugos:ui/pick
function mugos:ui/save
execute if score #shown mu matches 0 run function mugos:ui/retry
