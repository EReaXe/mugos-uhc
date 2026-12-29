data modify storage mugos:hud pos set from entity @s Pos
execute store result score #hx mu run data get storage mugos:hud pos[0]
execute store result score #hy mu run data get storage mugos:hud pos[1]
execute store result score #hz mu run data get storage mugos:hud pos[2]
data modify storage mugos:hud bar.arrow set value ""
data modify storage mugos:hud bar.heart set value ""
execute if entity @s[gamemode=spectator] in minecraft:overworld positioned 0 4096 0 if entity @s[distance=..1] run return run title @s actionbar {text:"İzlenebilecek takım arkadaşı yok",color:"gray"}
data modify storage mugos:hud bar.mcHealth set value "green"
data modify storage mugos:hud bar.mcArea set value "aqua"
data modify storage mugos:hud bar.mcWidth set value "gray"
execute if dimension minecraft:overworld run function mugos:hud/edge
execute if score #locator mu matches 1 if entity @s[tag=mu_alive] run function mugos:hud/target
function mugos:hud/render with storage mugos:hud bar
tag @a[tag=mu_pointer] remove mu_pointer
