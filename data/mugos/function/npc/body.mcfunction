data merge entity @s {Tags:["mu_npc"],hide_description:1b,CustomNameVisible:1b,Invulnerable:1b,immovable:1b,attributes:[{id:"minecraft:max_health",base:1024d},{id:"minecraft:knockback_resistance",base:1d},{id:"minecraft:explosion_knockback_resistance",base:1d}]}
$data modify entity @s profile set value {name:"$(player)"}
data modify entity @s Health set value 1000f
data modify entity @s Rotation set from storage mugos:npc body.Rotation
execute if score #combat mu matches 1 run data merge entity @s {Invulnerable:0b}
data modify entity @s Fire set from storage mugos:npc body.Fire
data modify entity @s equipment set from storage mugos:npc body.equipment
data modify entity @s equipment.mainhand set from storage mugos:npc body.SelectedItem
data modify entity @s active_effects set from storage mugos:npc body.active_effects
effect clear @s minecraft:regeneration
effect clear @s minecraft:absorption
$scoreboard players set @s mu_id $(id)
$scoreboard players set @s mu_team $(team)
$team join mu$(team) @s
execute if score #own mu matches 1 run tag @s add mu_own
function mugos:npc/chunk
scoreboard players operation @s mu_cx = #nx2 mu
scoreboard players operation @s mu_cz = #nz2 mu
execute store result score @s mu_cap run data get storage mugos:npc body.Health 100
scoreboard players set #a mu 0
execute store result score #a mu run data get storage mugos:npc body.AbsorptionAmount 100
scoreboard players operation @s mu_real = @s mu_cap
scoreboard players operation @s mu_real += #a mu
$scoreboard players operation #live mu = $(player) mu_hp
scoreboard players operation #live mu *= #hundred mu
execute if score #live mu matches 1.. run scoreboard players operation @s mu_real < #live mu
$execute if score $(player) mu_debt matches 1.. run scoreboard players operation @s mu_real -= $(player) mu_debt
$scoreboard players set $(player) mu_debt 0
execute if score @s mu_real matches ..0 run scoreboard players set @s mu_real 1
scoreboard players set @s mu_last 100000
scoreboard players set @s mu_got 0
function mugos:npc/status
function mugos:npc/label with storage mugos:npc label
$execute if score $(player) mu_depth matches -999.. run scoreboard players operation @s mu_depth = $(player) mu_depth
