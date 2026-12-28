execute unless score #active mu matches 1 as @a[tag=mu_locked] run function mugos:launch/unlock
execute if score #active mu matches 1 in minecraft:overworld run function mugos:match
execute if score #countdown mu matches 1.. in minecraft:overworld run function mugos:countdown/tick
execute as @a[tag=mu_admin] at @s run function mugos:ui/listen
execute as @a[scores={uhc=1..}] at @s run function mugos:player/listen
scoreboard players enable @a uhc
execute if score #ready mu matches 1 run function mugos:gen/validate
execute if score #lobby mu matches 1 in minecraft:overworld run function mugos:lobby/tick with storage mugos:game lobby
execute if score #gen mu matches 1 in minecraft:overworld run function mugos:gen/tick
execute if score #pending mu matches 1 if score #active mu matches 0 run scoreboard players add #poll mu 1
execute if score #pending mu matches 1 if score #poll mu matches 20.. run function mugos:tournament/poll
