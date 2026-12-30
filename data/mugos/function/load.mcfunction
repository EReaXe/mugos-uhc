scoreboard objectives add mu dummy
scoreboard objectives add mu_death deathCount
scoreboard objectives add mu_round dummy
scoreboard players add #active mu 0
scoreboard players add #round mu 0
execute if score #active mu matches 0 unless score #profile mu matches 91 run function mugos:defaults
execute unless score #setup mu matches 1 run function mugos:init_teams
scoreboard objectives add mu_id dummy
scoreboard players add #uid mu 0
scoreboard objectives add mu_menu trigger
scoreboard objectives add mu_pick trigger
scoreboard objectives add mu_target dummy
scoreboard objectives add mu_staff dummy
scoreboard players add #lobby mu 0
scoreboard players add #gen mu 0
scoreboard players add #armed mu 0
scoreboard players add #ready mu 0
scoreboard players add #done mu 0
scoreboard players add #total mu 0
scoreboard players set #sixteen mu 16
scoreboard players set #two mu 2
scoreboard objectives add mu_hostid dummy
scoreboard players add #countdown mu 0
scoreboard players set #launch mu 0
scoreboard players set #turn mu 360
scoreboard players set #sector mu 45
execute unless score #radarVersion mu matches 1 run scoreboard players set #locator mu 1
scoreboard players set #radarVersion mu 1
scoreboard objectives add mu_edit dummy
function mugos:names/init
scoreboard players add #pending mu 0
scoreboard players set #sixty mu 60
scoreboard players set #hundred mu 100
execute unless score #layoutVersion mu matches 1 if score #active mu matches 0 run scoreboard players set #ready mu 0
scoreboard players set #layoutVersion mu 1
scoreboard objectives add mu_block dummy
scoreboard objectives add mu_depth dummy
scoreboard objectives add mu_away dummy
scoreboard objectives add mu_left minecraft.custom:minecraft.leave_game
scoreboard objectives add mu_team dummy
scoreboard objectives add mu_hp health {text:"❤",color:"red"}
scoreboard objectives add mu_hplast dummy
scoreboard objectives add mu_real dummy
scoreboard objectives add mu_abs dummy
scoreboard objectives add mu_cap dummy
scoreboard objectives add mu_last dummy
scoreboard objectives add mu_npc dummy
scoreboard objectives add mu_debt dummy
scoreboard objectives add mu_dirty dummy
scoreboard objectives add mu_phase dummy
execute if score #active mu matches 1 as @a[tag=mu_alive] unless score @s mu_phase matches 0..1 run function mugos:npc/phase
scoreboard objectives add mu_cx dummy
scoreboard objectives add mu_cz dummy
scoreboard objectives add mu_taken minecraft.custom:minecraft.damage_taken
scoreboard objectives add mu_tlast dummy
scoreboard objectives add mu_got dummy
scoreboard objectives add mu_dealt dummy
scoreboard objectives add mu_kill dummy
scoreboard objectives add mu_tab dummy
scoreboard players add #sidebar mu 0
scoreboard players add #boss mu 0
scoreboard objectives add mu_heal dummy
scoreboard objectives add mu_dia1 minecraft.mined:minecraft.diamond_ore
scoreboard objectives add mu_dia2 minecraft.mined:minecraft.deepslate_diamond_ore
scoreboard objectives add mu_dia dummy
scoreboard objectives add mu_gap minecraft.used:minecraft.golden_apple
scoreboard objectives add mu_far dummy
scoreboard objectives add mu_life dummy
scoreboard objectives add mu_mvp dummy
scoreboard objectives add mu_val trigger
scoreboard objectives add mu_key dummy
scoreboard objectives add uhc trigger
scoreboard objectives add mu_rep dummy
scoreboard objectives add mu_wait dummy
scoreboard players add #settle mu 0
scoreboard players add #retry mu 0
scoreboard players add #used mu 0
scoreboard players add #clock mu 0
scoreboard players set #neg mu -1
scoreboard players set #ten mu 10
function mugos:board/load
execute unless score #grace mu matches 1.. run scoreboard players set #grace mu 300
scoreboard players add #feedback mu 0
function mugos:config/feedback
execute if score #active mu matches 0 if score #practice mu matches 1 run function mugos:config/restore_own
execute unless score #rise mu matches 1.. run scoreboard players set #rise mu 60
execute unless score #reenter mu matches 1.. run scoreboard players set #reenter mu 15
# Eski dünyalarda elle değiştirilmiş mesafeyi koru.
execute unless score #manualGap mu matches 0..1 unless score #gap mu matches 350 run scoreboard players set #manualGap mu 1
scoreboard players add #manualGap mu 0
scoreboard players add #manualMargin mu 0
execute if score #active mu matches 0 run function mugos:config/spacing
