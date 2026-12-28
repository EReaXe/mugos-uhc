scoreboard players set #pulse mu 0
effect give @a minecraft:resistance 3 4 true
effect give @a minecraft:saturation 1 1 true
execute if score #gen mu matches 1 run title @a actionbar [{text:"Alan hazırlanıyor  ",color:"aqua"},{score:{name:"#done",objective:"mu"}},{text:" / "},{score:{name:"#total",objective:"mu"}},{text:" chunk"}]
execute if score #gen mu matches 0 if score #ready mu matches 0 run title @a actionbar {text:"mugo's uhc  •  Hazırlık lobisi",color:"gold"}
execute if score #countdown mu matches 0 if score #gen mu matches 0 if score #ready mu matches 1 run title @a actionbar {text:"Alan hazır  •  Başlangıç bekleniyor",color:"green"}
