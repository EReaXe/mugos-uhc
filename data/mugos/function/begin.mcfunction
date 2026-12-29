execute if score #sites mu < #teams mu run return run function mugos:placement/short
function mugos:grace/init
function mugos:placement/pick
function mugos:lobby/close with storage mugos:game lobby
scoreboard players set #armed mu 0
$worldborder center $(x) $(z)
$worldborder set $(width)
$worldborder damage buffer $(buffer)
worldborder damage amount 1
worldborder warning distance 20
worldborder warning time 30s
execute store result score #old_nether mu run gamerule allow_entering_nether_using_portals
execute if score #nether mu matches 1 run gamerule allow_entering_nether_using_portals true
execute if score #nether mu matches 0 run gamerule allow_entering_nether_using_portals false
execute store result score #old_locator mu run gamerule locator_bar
gamerule locator_bar false
execute store result score #old_death mu run gamerule show_death_messages
execute if score #death mu matches 1 run gamerule show_death_messages true
execute if score #death mu matches 0 run gamerule show_death_messages false
execute store result score #old_adv mu run gamerule show_advancement_messages
execute if score #adv mu matches 1 run gamerule show_advancement_messages true
execute if score #adv mu matches 0 run gamerule show_advancement_messages false
execute store result score #old_weather mu run gamerule advance_weather
execute if score #weather mu matches 1 run gamerule advance_weather true
execute if score #weather mu matches 0 run gamerule advance_weather false
execute store result score #old_cycle mu run gamerule advance_time
execute if score #cycle mu matches 1 run gamerule advance_time true
execute if score #cycle mu matches 0 run gamerule advance_time false
execute store result score #old_phantom mu run gamerule spawn_phantoms
execute if score #phantom mu matches 1 run gamerule spawn_phantoms true
execute if score #phantom mu matches 0 run gamerule spawn_phantoms false
execute store result score #old_mob mu run gamerule spawn_mobs
execute if score #mob mu matches 1 run gamerule spawn_mobs true
execute if score #mob mu matches 0 run gamerule spawn_mobs false
execute store result score #old_grief mu run gamerule mob_griefing
execute if score #grief mu matches 1 run gamerule mob_griefing true
execute if score #grief mu matches 0 run gamerule mob_griefing false
execute store result score #old_debug mu run gamerule reduced_debug_info
execute if score #debug mu matches 1 run gamerule reduced_debug_info true
execute if score #debug mu matches 0 run gamerule reduced_debug_info false
execute store result score #old_spectate mu run gamerule spectators_generate_chunks
execute if score #spectate mu matches 1 run gamerule spectators_generate_chunks true
execute if score #spectate mu matches 0 run gamerule spectators_generate_chunks false
execute store result score #old_regen mu run gamerule natural_health_regeneration
gamerule natural_health_regeneration false
execute store result score #old_respawn mu run gamerule immediate_respawn
gamerule immediate_respawn true
execute store result score #old_keep mu run gamerule keep_inventory
gamerule keep_inventory false
execute store result score #old_combat mu run gamerule pvp
gamerule pvp false
execute store result score #old_diff mu run difficulty
execute if score #difficulty mu matches 1 run difficulty easy
execute if score #difficulty mu matches 2 run difficulty normal
execute if score #difficulty mu matches 3 run difficulty hard
team modify mu1 friendlyFire false
team modify mu2 friendlyFire false
team modify mu3 friendlyFire false
team modify mu4 friendlyFire false
team modify mu5 friendlyFire false
team modify mu6 friendlyFire false
team modify mu7 friendlyFire false
team modify mu8 friendlyFire false
team modify mu9 friendlyFire false
team modify mu10 friendlyFire false
team modify mu11 friendlyFire false
team modify mu12 friendlyFire false
scoreboard players add #round mu 1
scoreboard players operation @a[tag=mu_play] mu_round = #round mu
scoreboard players set @a[tag=mu_play] mu_death 0
tag @a remove mu_alive
tag @a[tag=mu_play] add mu_alive
gamemode spectator @a[tag=!mu_play]
gamemode survival @a[tag=mu_alive]
execute as @a[tag=mu_alive] run attribute @s minecraft:max_health base set 20
clear @a[tag=mu_alive]
item replace entity @a[tag=mu_alive] enderchest.0 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.1 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.2 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.3 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.4 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.5 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.6 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.7 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.8 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.9 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.10 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.11 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.12 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.13 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.14 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.15 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.16 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.17 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.18 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.19 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.20 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.21 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.22 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.23 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.24 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.25 with minecraft:air
item replace entity @a[tag=mu_alive] enderchest.26 with minecraft:air
experience set @a[tag=mu_alive] 0 levels
experience set @a[tag=mu_alive] 0 points
effect clear @a[tag=mu_alive]
effect give @a[tag=mu_alive] minecraft:instant_health 1 5 true
effect give @a[tag=mu_alive] minecraft:saturation 1 5 true
scoreboard players set #tick mu 0
scoreboard players set #sec mu 0
scoreboard players set #active mu 1
scoreboard players set #finished mu 0
scoreboard players set #stage mu 0
scoreboard players set #meet mu 0
scoreboard players reset @a mu_depth
scoreboard players set #used mu 1
execute if score #boss mu matches 1 run bossbar add mugos:next {text:"Mugo's UHC"}
execute if score #boss mu matches 1 run bossbar set mugos:next color yellow
execute if score #boss mu matches 1 run bossbar set mugos:next visible true
execute if score #boss mu matches 1 run bossbar set mugos:next players @a
scoreboard players set #shrinking mu 0
scoreboard players set #combat mu 0
scoreboard players operation #left mu = #teams mu
scoreboard players operation #souls mu = #seen mu
scoreboard players operation #oldLeft mu = #teams mu
function mugos:stats/reset
# Yerleşme sırasında ayrılan oyuncu için de başlangıç kaydı gerekli.
execute as @a[tag=mu_alive] run function mugos:npc/snap
function mugos:board/hide
scoreboard players reset * mu_tab
scoreboard players set @a[tag=mu_alive] mu_tab 0
execute as @a[tag=mu_alive] run function mugos:board/tab {kills:0}
scoreboard objectives setdisplay list mu_tab
execute if score #sidebar mu matches 1 run function mugos:board/show
execute as @a[tag=mu_alive] run function mugos:launch/lock
title @a title {text:"Hazır olun",color:"gold"}
scoreboard players set #settle mu 1
