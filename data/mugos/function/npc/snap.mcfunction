data modify storage mugos:npc cur set from entity @s
execute store result score #h mu run data get storage mugos:npc cur.Health 100
scoreboard players set #a mu 0
execute store result score #a mu run data get storage mugos:npc cur.AbsorptionAmount 100
execute if score #h mu > @s mu_real run scoreboard players operation @s mu_heal += #h mu
execute if score #h mu > @s mu_real run scoreboard players operation @s mu_heal -= @s mu_real
scoreboard players operation @s mu_real = #h mu
scoreboard players operation @s mu_abs = #a mu
scoreboard players set @s mu_dirty 0
data modify storage mugos:npc keep set value {Inventory:[],equipment:{},active_effects:[]}
data modify storage mugos:npc keep.Pos set from storage mugos:npc cur.Pos
data modify storage mugos:npc keep.Rotation set from storage mugos:npc cur.Rotation
data modify storage mugos:npc keep.Motion set from storage mugos:npc cur.Motion
data modify storage mugos:npc keep.Health set from storage mugos:npc cur.Health
data modify storage mugos:npc keep.AbsorptionAmount set from storage mugos:npc cur.AbsorptionAmount
data modify storage mugos:npc keep.Inventory set from storage mugos:npc cur.Inventory
data modify storage mugos:npc keep.equipment set from storage mugos:npc cur.equipment
data modify storage mugos:npc keep.SelectedItem set from storage mugos:npc cur.SelectedItem
data modify storage mugos:npc keep.active_effects set from storage mugos:npc cur.active_effects
data modify storage mugos:npc keep.Fire set from storage mugos:npc cur.Fire
data modify storage mugos:npc keep.XpLevel set from storage mugos:npc cur.XpLevel
data modify storage mugos:npc keep.Dimension set from storage mugos:npc cur.Dimension
execute store result storage mugos:npc arg.id int 1 run scoreboard players get @s mu_id
function mugos:npc/keep with storage mugos:npc arg
