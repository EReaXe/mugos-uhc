execute if score #pending mu matches 1 run return 0
scoreboard players set #pending mu 1
scoreboard players add #hostId mu 1
scoreboard players operation @s mu_hostid = #hostId mu
scoreboard players operation #requested mu = #needed mu
tellraw @a [{text:"Kadro bekleniyor. Tam takım halinde hazır olması gereken oyuncu sayısı ",color:"yellow"},{score:{name:"#needed",objective:"mu"}}]
