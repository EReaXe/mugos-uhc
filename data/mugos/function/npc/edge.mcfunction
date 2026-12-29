execute unless dimension minecraft:overworld run return 0
execute store result score #dx mu run data get entity @s Pos[0] 10
execute store result score #dz mu run data get entity @s Pos[2] 10
scoreboard players operation #ox mu = #x mu
scoreboard players operation #oz mu = #z mu
scoreboard players operation #ox mu *= #ten mu
scoreboard players operation #oz mu *= #ten mu
scoreboard players operation #dx mu -= #ox mu
scoreboard players operation #dz mu -= #oz mu
execute if score #dx mu matches ..-1 run scoreboard players operation #dx mu *= #neg mu
execute if score #dz mu matches ..-1 run scoreboard players operation #dz mu *= #neg mu
scoreboard players operation #dx mu > #dz mu
execute store result score #edge mu run worldborder get
scoreboard players set #five mu 5
scoreboard players operation #edge mu *= #five mu
scoreboard players operation #dx mu -= #edge mu
execute unless score #dx mu matches 1.. run return 0
scoreboard players operation #dx mu /= #ten mu
scoreboard players operation #dx mu -= #buffer mu
execute if score #dx mu matches ..-1 run return 0
execute if score #dx mu matches 0 run scoreboard players set #dx mu 1
# Sınır hasarı PvP korumasından ve son saldırgandan bağımsızdır.
scoreboard players set #byPlayer mu 0
scoreboard players operation #lost mu = #dx mu
scoreboard players operation #lost mu *= #hundred mu
function mugos:npc/apply
