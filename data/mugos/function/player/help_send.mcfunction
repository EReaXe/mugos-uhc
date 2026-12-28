scoreboard players set #free mu 1
execute store result score #time mu run time query gametime
scoreboard players operation #since mu = #time mu
scoreboard players operation #since mu -= @s mu_wait
execute if score @s mu_wait matches 1.. if score #since mu matches 0..199 run scoreboard players set #free mu 0
execute if score #free mu matches 0 run return run function mugos:player/notice {mctext:"yellow",text:"Yeni bir bildirim için 10 saniye bekleyin."}
scoreboard players operation @s mu_wait = #time mu
execute if score @s uhc matches 31 run data modify storage mugos:ui rep.reason set value "Takıldım"
execute if score @s uhc matches 32 run data modify storage mugos:ui rep.reason set value "Bağlantı sorunu"
execute if score @s uhc matches 33 run data modify storage mugos:ui rep.reason set value "Kural sorusu"
execute if score @s uhc matches 34 run data modify storage mugos:ui rep.reason set value "Oyun hatası"
execute if score @s uhc matches 35 run data modify storage mugos:ui rep.reason set value "Yönetici gelsin"
execute store result score #wx mu run data get entity @s Pos[0]
execute store result score #wy mu run data get entity @s Pos[1]
execute store result score #wz mu run data get entity @s Pos[2]
tag @s add mu_sender
tellraw @a[tag=mu_admin] [{text:"[Yardım] ",color:"aqua",bold:true},{selector:"@a[tag=mu_sender,limit=1]",bold:false},{text:"  ",bold:false},{storage:"mugos:ui",nbt:"rep.reason",interpret:true,color:"yellow",bold:false},{text:"  ",bold:false},{score:{name:"#wx",objective:"mu"},color:"gray",bold:false},{text:" ",bold:false},{score:{name:"#wy",objective:"mu"},color:"gray",bold:false},{text:" ",bold:false},{score:{name:"#wz",objective:"mu"},color:"gray",bold:false}]
tag @s remove mu_sender
execute unless entity @a[tag=mu_admin] run return run function mugos:player/notice {mctext:"yellow",text:"Şu anda çevrimiçi yönetici yok, bildirimin kimseye ulaşmadı. Biraz sonra yeniden dene."}
function mugos:player/notice {mctext:"green",text:"Yöneticilere haber verildi."}
