tag @s remove mu_alive
clear @s
experience set @s 0 levels
experience set @s 0 points
scoreboard players set @s mu_debt 0
function mugos:launch/unlock
gamemode spectator @s
scoreboard players display numberformat @s mu_tab fixed {text:"✖ Elendi",color:"red"}
tellraw @s {text:"Bağlantınız yokken elendiniz.",color:"red"}
