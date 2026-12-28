data modify storage mugos:game roster set value []
data modify storage mugos:game firsts set value []
data modify storage mugos:npc s set value {}
scoreboard players set @a[tag=mu_play] mu_left 0
scoreboard players set #slot1 mu 0
scoreboard players set #slot2 mu 0
scoreboard players set #slot3 mu 0
scoreboard players set #slot4 mu 0
scoreboard players set #slot5 mu 0
scoreboard players set #slot6 mu 0
scoreboard players set #slot7 mu 0
scoreboard players set #slot8 mu 0
scoreboard players set #slot9 mu 0
scoreboard players set #slot10 mu 0
scoreboard players set #slot11 mu 0
scoreboard players set #slot12 mu 0
execute as @a[tag=mu_play] at @s run function mugos:grace/add
execute store result score #seen mu if entity @a[tag=mu_play]
