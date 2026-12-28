scoreboard players set #gen mu 0
scoreboard players operation #sea mu *= #two mu
scoreboard players operation #peaks mu *= #two mu
execute if score #checkCenter mu matches 1 if score #sea mu >= #sampled mu run return run function mugos:placement/bad_center
execute if score #checkCenter mu matches 1 if score #peaks mu >= #sampled mu run return run function mugos:placement/bad_center
execute if score #plain mu matches 0 run tellraw @a[tag=mu_admin] {text:"Merkezde ova veya seyrek orman örneği bulunmadı.",color:"yellow"}
execute if score #sites mu < #teams mu run return run function mugos:placement/short
scoreboard players set #ready mu 1
scoreboard players set #retry mu 0
tellraw @a {text:"Tüm alan yüklendi.",color:"green"}
execute unless score #armed mu matches 1 run return 0
scoreboard players set #armed mu 0
execute unless entity @a[tag=mu_admin,tag=mu_host] run return run tellraw @a {text:"Yönetici çevrimdışı. Başlatma onayı bekleniyor.",color:"yellow"}
execute as @a[tag=mu_admin,tag=mu_host] if score @s mu_hostid = #hostId mu at @s run function mugos:start
