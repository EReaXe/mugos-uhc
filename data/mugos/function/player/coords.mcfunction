execute unless score #active mu matches 1 run return run tellraw @s {text:"Maç henüz başlamadı.",color:"yellow"}
execute unless entity @s[tag=mu_alive] run return run tellraw @s {text:"Koordinatı yalnızca yaşayan oyuncular paylaşabilir.",color:"yellow"}
execute store result score #wx mu run data get entity @s Pos[0]
execute store result score #wy mu run data get entity @s Pos[1]
execute store result score #wz mu run data get entity @s Pos[2]
scoreboard players operation #pt mu = @s mu_team
tag @s add mu_sender
execute as @a[tag=mu_alive] if score @s mu_team = #pt mu run tellraw @s [{text:"[Takım] ",color:"aqua"},{selector:"@a[tag=mu_sender,limit=1]"},{text:"  X ",color:"gray"},{score:{name:"#wx",objective:"mu"}},{text:"  Y ",color:"gray"},{score:{name:"#wy",objective:"mu"}},{text:"  Z ",color:"gray"},{score:{name:"#wz",objective:"mu"}}]
tag @s remove mu_sender
