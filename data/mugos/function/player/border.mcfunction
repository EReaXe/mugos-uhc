execute in minecraft:overworld store result score #size mu run worldborder get
scoreboard players operation #radius mu = #size mu
scoreboard players operation #radius mu /= #two mu
tellraw @s [{text:"Sınır  ",color:"aqua"},{text:"±",color:"white"},{score:{name:"#radius",objective:"mu"}},{text:"  (genişlik ",color:"gray"},{score:{name:"#size",objective:"mu"}},{text:")",color:"gray"}]
execute unless score #active mu matches 1 run return run tellraw @s {text:"Maç henüz başlamadı.",color:"yellow"}
execute if score #stage mu matches 0 run tellraw @s [{text:"Sonraki hedef  ",color:"gray"},{score:{name:"#mid",objective:"mu"}},{text:" blok, daralma "},{score:{name:"#delay",objective:"mu"}},{text:". dakikada başlar"}]
execute if score #stage mu matches 1 run tellraw @s [{text:"Hedef  ",color:"gray"},{score:{name:"#mid",objective:"mu"}},{text:" blok"}]
execute if score #stage mu matches 2 run tellraw @s [{text:"Hedef  ",color:"gray"},{score:{name:"#late",objective:"mu"}},{text:" blok"}]
execute if score #stage mu matches 3 run tellraw @s [{text:"Hedef  ",color:"gray"},{score:{name:"#final",objective:"mu"}},{text:" blok"}]
