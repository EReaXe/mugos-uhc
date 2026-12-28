scoreboard players set #lobby mu 0
execute if score #beforeLobby mu matches 1 run gamerule pvp true
tag @a remove mu_inside
$execute positioned $(x) 300 $(z) run fill ~-6 ~ ~-6 ~6 ~ ~6 air replace minecraft:light_blue_stained_glass
$execute positioned $(x) 300 $(z) run fill ~-6 ~ ~-6 ~6 ~ ~6 air replace minecraft:tinted_glass
$execute positioned $(x) 300 $(z) run fill ~-6 ~ ~-6 ~6 ~ ~6 air replace minecraft:sea_lantern
