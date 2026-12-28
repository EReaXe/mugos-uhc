# {op:"add"} or {op:"remove"}; never changes @s
function mugos:ui/staff_find
scoreboard players reset @s mu_staff
execute unless entity @a[tag=mu_picked] run return run function mugos:ui/staff
execute if entity @s[tag=mu_picked] run return run function mugos:ui/staff
$tag @a[tag=mu_picked] $(op) mu_admin
execute as @a[tag=mu_picked,tag=mu_admin] run tellraw @s {text:"Artık yöneticisiniz. Paneli G → Yönetici paneli ile açın.",color:"green"}
execute as @a[tag=mu_picked,tag=!mu_admin] run tellraw @s {text:"Yönetici yetkiniz kaldırıldı.",color:"yellow"}
dialog clear @a[tag=mu_picked,tag=!mu_admin]
scoreboard players reset @a[tag=mu_picked,tag=!mu_admin] mu_menu
scoreboard players reset @a[tag=mu_picked,tag=!mu_admin] mu_pick
scoreboard players reset @a[tag=mu_picked,tag=!mu_admin] mu_staff
scoreboard players reset @a[tag=mu_picked,tag=!mu_admin] mu_val
tag @a remove mu_picked
function mugos:ui/staff
