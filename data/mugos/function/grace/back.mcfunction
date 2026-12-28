scoreboard players set @s mu_left 0
# Aynı tikte bir giriş ve bir çıkış varsa kişi sayısı değişmez.
scoreboard players set #seen mu -1
function mugos:launch/unlock
execute unless score @s mu_phase matches 0..1 run function mugos:npc/phase
execute store result storage mugos:game grace.id int 1 run scoreboard players get @s mu_id
function mugos:grace/verify with storage mugos:game grace
