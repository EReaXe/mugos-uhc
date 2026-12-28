execute unless score @s mu_rep matches 1.. run return run function mugos:player/notice {mctext:"yellow",text:"Önce şikâyet edeceğin başka bir oyuncuyu seç."}
execute if score @s mu_rep = @s mu_id run return run function mugos:player/notice {mctext:"yellow",text:"Önce şikâyet edeceğin başka bir oyuncuyu seç."}
scoreboard players set #free mu 1
execute store result score #time mu run time query gametime
scoreboard players operation #since mu = #time mu
scoreboard players operation #since mu -= @s mu_wait
execute if score @s mu_wait matches 1.. if score #since mu matches 0..199 run scoreboard players set #free mu 0
execute if score #free mu matches 0 run return run function mugos:player/notice {mctext:"yellow",text:"Yeni bir bildirim için 10 saniye bekleyin."}
scoreboard players operation @s mu_wait = #time mu
execute if score @s uhc matches 21 run data modify storage mugos:ui rep.reason set value "Hile veya X-Ray"
execute if score @s uhc matches 22 run data modify storage mugos:ui rep.reason set value "PvP öncesi zarar verme"
execute if score @s uhc matches 23 run data modify storage mugos:ui rep.reason set value "Takım öldürme"
execute if score @s uhc matches 24 run data modify storage mugos:ui rep.reason set value "Takımlar arası ittifak"
execute if score @s uhc matches 25 run data modify storage mugos:ui rep.reason set value "Yayından konum öğrenme"
execute if score @s uhc matches 26 run data modify storage mugos:ui rep.reason set value "Diğer"
tag @a remove mu_target_tag
execute store result storage mugos:ui rep.id int 1 run scoreboard players get @s mu_rep
function mugos:player/report_mark with storage mugos:ui rep
execute unless entity @a[tag=mu_target_tag] run return run function mugos:player/notice {mctext:"yellow",text:"Bu oyuncu artık çevrimiçi değil."}
scoreboard players reset @s mu_rep
tag @s add mu_sender
tellraw @a[tag=mu_admin] [{text:"[Şikâyet] ",color:"red",bold:true},{selector:"@a[tag=mu_sender,limit=1]",bold:false},{text:" → ",color:"gray",bold:false},{selector:"@a[tag=mu_target_tag,limit=1]",bold:false},{text:"  ",bold:false},{storage:"mugos:ui",nbt:"rep.reason",interpret:true,color:"yellow",bold:false}]
tag @s remove mu_sender
tag @a remove mu_target_tag
execute unless entity @a[tag=mu_admin] run return run function mugos:player/notice {mctext:"yellow",text:"Şu anda çevrimiçi yönetici yok, bildirimin kimseye ulaşmadı. Biraz sonra yeniden dene."}
function mugos:player/notice {mctext:"green",text:"Şikâyetin yöneticilere iletildi."}
