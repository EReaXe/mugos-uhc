execute unless entity @s[tag=mu_village] run tellraw @s {text:"Bu maçta köylü ticareti kapalı.",color:"yellow"}
tag @s add mu_village
execute as @e[type=minecraft:villager,distance=..6] run function mugos:restrict/merchant
