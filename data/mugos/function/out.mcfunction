tag @s remove mu_alive
gamemode spectator @s
scoreboard players display numberformat @s mu_tab fixed {text:"✖ Elendi",color:"red"}
tellraw @a [{selector:"@s",color:"red"},{text:" elendi."}]
execute store result storage mugos:game fall.id int 1 run scoreboard players get @s mu_id
execute store result storage mugos:game fall.team int 1 run scoreboard players get @s mu_team
function mugos:tournament/fall with storage mugos:game fall
