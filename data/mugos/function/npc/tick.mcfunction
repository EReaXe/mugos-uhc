execute store result score #now mu run data get entity @s Health 100
scoreboard players operation #lost mu = @s mu_last
scoreboard players operation #lost mu -= #now mu
scoreboard players operation @s mu_last = #now mu
execute if score #lost mu matches 1.. run function mugos:npc/hurt
execute if score @s mu_real matches ..0 run return run function mugos:npc/die
# Önce öldürme kredisini ver. Eski saldırgan sonraki çevre hasarına taşınmasın.
execute if score #lost mu matches 1.. run data remove entity @s last_hurt_by_mob
execute if score @s mu_last matches ..50000 run data modify entity @s Health set value 1000f
execute if score @s mu_last matches ..50000 run scoreboard players set @s mu_last 100000
execute if score #tick mu matches 0 run function mugos:npc/edge
execute if score #tick mu matches 10 run function mugos:npc/edge
execute if score @s mu_real matches ..0 run return run function mugos:npc/die
execute if score #tick mu matches 0 run function mugos:npc/anchor
execute if score #tick mu matches 0 run function mugos:npc/orphan
