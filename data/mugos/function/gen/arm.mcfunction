scoreboard players add #hostId mu 1
scoreboard players operation @s mu_hostid = #hostId mu
tag @a remove mu_host
tag @s add mu_host
scoreboard players set #armed mu 1
execute unless score #gen mu matches 1 run function mugos:gen/request
execute if score #armed mu matches 1 run tellraw @a {text:"Alan hazır olunca 10 saniyelik geri sayım başlayacak.",color:"gold"}
