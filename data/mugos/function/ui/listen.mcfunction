# tick, ortak menü komutunu player/listen içinde işleyecek. Önceki ekrandan yanıt gönderme.
execute if score @s uhc matches 1.. run return run function mugos:ui/reset_inputs
execute unless score @s mu_val matches -2147483648..2147483647 run scoreboard players set @s mu_val -2147483648
scoreboard players set #shown mu 1
execute if score @s mu_menu matches 1.. run scoreboard players set #shown mu 0
execute if score @s mu_pick matches 1.. run scoreboard players set #shown mu 0
execute unless score @s mu_val matches -2147483648 run scoreboard players set #shown mu 0
execute if score #shown mu matches 0 run function mugos:ui/dispatch
execute if score #shown mu matches 0 run dialog clear @s
function mugos:ui/reset_inputs
