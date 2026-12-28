execute unless entity @a run return 0
execute as @a[tag=mu_alive] unless score @s mu_round = #round mu run tag @s remove mu_alive
execute if score #settle mu matches 1.. run return run function mugos:launch/settle
scoreboard players add #clock mu 1
execute as @a[tag=mu_alive,scores={mu_left=1..}] run function mugos:grace/back
execute store result score #here mu if entity @a[tag=mu_alive]
execute unless score #here mu = #seen mu run function mugos:npc/scan
execute as @a[tag=mu_alive,scores={mu_death=1..}] run function mugos:out
execute as @a[tag=mu_alive,gamemode=spectator] run function mugos:out
execute as @e[type=minecraft:mannequin,tag=mu_npc] at @s run function mugos:npc/tick
tag @a[tag=mu_hitter] remove mu_hitter
execute if score #changed mu matches 1 run function mugos:tournament/check
execute unless score #active mu matches 1 run return 0
gamemode spectator @a[tag=!mu_alive,gamemode=!spectator]
execute as @a[gamemode=spectator,team=!] at @s run function mugos:watch/team
execute as @a[tag=mu_alive,scores={mu_dirty=1}] at @s run function mugos:restrict/items
execute if score #tick mu matches 5 as @a[tag=mu_alive,scores={mu_dirty=0}] run function mugos:restrict/items
execute if score #banTrade mu matches 1 as @a[tag=mu_alive] at @s run function mugos:restrict/village
execute as @a[tag=mu_alive] at @s if dimension minecraft:the_end run function mugos:restrict/return
execute if score #nether mu matches 0 as @a[tag=mu_alive] at @s if dimension minecraft:the_nether run function mugos:restrict/return
execute if score #meet mu matches 1 if score #nether mu matches 1 as @a[tag=mu_alive] at @s if dimension minecraft:the_nether run function mugos:restrict/return
execute as @a[tag=mu_alive,scores={mu_debt=1..}] run function mugos:npc/settle
execute as @a[tag=mu_alive] run function mugos:stats/tick
# İki grubu dönüşümlü kaydet. Can veya envanter değişiklikleri beklemez.
scoreboard players add #beat mu 1
scoreboard players operation #beat mu %= #two mu
execute as @a[tag=mu_alive] if score @s mu_phase = #beat mu run scoreboard players set @s mu_dirty 1
execute as @a[tag=mu_alive,scores={mu_dirty=1}] run function mugos:npc/snap
scoreboard players add #tick mu 1
execute if score #tick mu matches 10 if score #hud mu matches 1 if data storage mugos:hud bar.area as @a at @s run function mugos:hud/player
execute if score #tick mu matches 20.. run function mugos:second
