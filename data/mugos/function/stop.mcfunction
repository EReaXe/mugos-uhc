execute unless score #active mu matches 1 run return 0
scoreboard players set #active mu 0
scoreboard players set #ready mu 0
scoreboard players set #settle mu 0
execute as @e[type=minecraft:mannequin,tag=mu_npc] at @s run function mugos:npc/remove
execute as @a run function mugos:launch/unlock
scoreboard players set @a mu_debt 0
function mugos:board/hide
data remove storage mugos:game roster
execute as @e[type=minecraft:villager,tag=mu_shop] if data entity @s {Age:-10} run data merge entity @s {Age:0}
tag @e[type=minecraft:villager,tag=mu_shop] remove mu_shop
tag @a remove mu_camera
bossbar remove mugos:next
execute as @a[gamemode=spectator,team=!] run spectate
title @a actionbar {text:""}
execute in minecraft:overworld run function mugos:reset_border with storage mugos:game settings
execute if score #old_nether mu matches 1 run gamerule allow_entering_nether_using_portals true
execute if score #old_nether mu matches 0 run gamerule allow_entering_nether_using_portals false
execute if score #old_locator mu matches 1 run gamerule locator_bar true
execute if score #old_locator mu matches 0 run gamerule locator_bar false
execute if score #old_death mu matches 1 run gamerule show_death_messages true
execute if score #old_death mu matches 0 run gamerule show_death_messages false
execute if score #old_adv mu matches 1 run gamerule show_advancement_messages true
execute if score #old_adv mu matches 0 run gamerule show_advancement_messages false
execute if score #old_weather mu matches 1 run gamerule advance_weather true
execute if score #old_weather mu matches 0 run gamerule advance_weather false
execute if score #old_cycle mu matches 1 run gamerule advance_time true
execute if score #old_cycle mu matches 0 run gamerule advance_time false
execute if score #old_phantom mu matches 1 run gamerule spawn_phantoms true
execute if score #old_phantom mu matches 0 run gamerule spawn_phantoms false
execute if score #old_mob mu matches 1 run gamerule spawn_mobs true
execute if score #old_mob mu matches 0 run gamerule spawn_mobs false
execute if score #old_grief mu matches 1 run gamerule mob_griefing true
execute if score #old_grief mu matches 0 run gamerule mob_griefing false
execute if score #old_debug mu matches 1 run gamerule reduced_debug_info true
execute if score #old_debug mu matches 0 run gamerule reduced_debug_info false
execute if score #old_spectate mu matches 1 run gamerule spectators_generate_chunks true
execute if score #old_spectate mu matches 0 run gamerule spectators_generate_chunks false
execute if score #old_regen mu matches 1 run gamerule natural_health_regeneration true
execute if score #old_regen mu matches 0 run gamerule natural_health_regeneration false
execute if score #old_respawn mu matches 1 run gamerule immediate_respawn true
execute if score #old_respawn mu matches 0 run gamerule immediate_respawn false
execute if score #old_keep mu matches 1 run gamerule keep_inventory true
execute if score #old_keep mu matches 0 run gamerule keep_inventory false
execute if score #old_combat mu matches 1 run gamerule pvp true
execute if score #old_combat mu matches 0 run gamerule pvp false
execute if score #old_diff mu matches 0 run difficulty peaceful
execute if score #old_diff mu matches 1 run difficulty easy
execute if score #old_diff mu matches 2 run difficulty normal
execute if score #old_diff mu matches 3 run difficulty hard
tellraw @a {text:"Maç sona erdi.",color:"gold"}
