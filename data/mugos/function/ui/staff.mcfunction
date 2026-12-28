# Online players; a click opens ui/staff_pick. Codes: 100000 + mu_id
data modify storage mugos:ui view.list set value []
execute store result storage mugos:ui view.admins int 1 if entity @a[tag=mu_admin]
execute as @a[tag=mu_admin] at @s run function mugos:ui/staff_row
execute as @a[tag=!mu_admin] at @s run function mugos:ui/staff_row
function mugos:ui/flag {k:"feedback",s:"feedback"}
function mugos:ui/staff_foot with storage mugos:ui view
function mugos:ui/staff_show with storage mugos:ui view
