execute if score #active mu matches 1 run return 0
execute unless score #lobby mu matches 1 run return run function mugos:ui/need_lobby
execute if score #gen mu matches 1 run return run function mugos:ui/progress
function mugos:gen/validate
execute if score #ready mu matches 1 run return run function mugos:ui/progress
scoreboard players set #ready mu 0
scoreboard players set #done mu 0
scoreboard players set #wait mu 0
data modify storage mugos:gen queue set value []
scoreboard players operation #gw mu = #width mu
scoreboard players operation #half mu = #width mu
scoreboard players add #half mu 1
scoreboard players operation #half mu /= #two mu
scoreboard players operation #gx mu = #x mu
scoreboard players operation #minx mu = #x mu
scoreboard players operation #minx mu -= #half mu
scoreboard players operation #minx mu /= #sixteen mu
scoreboard players operation #maxx mu = #x mu
scoreboard players operation #maxx mu += #half mu
scoreboard players remove #maxx mu 1
scoreboard players operation #maxx mu /= #sixteen mu
scoreboard players operation #nx mu = #maxx mu
scoreboard players operation #nx mu -= #minx mu
scoreboard players add #nx mu 1
scoreboard players operation #cx mu = #minx mu
scoreboard players operation #gz mu = #z mu
scoreboard players operation #minz mu = #z mu
scoreboard players operation #minz mu -= #half mu
scoreboard players operation #minz mu /= #sixteen mu
scoreboard players operation #maxz mu = #z mu
scoreboard players operation #maxz mu += #half mu
scoreboard players remove #maxz mu 1
scoreboard players operation #maxz mu /= #sixteen mu
scoreboard players operation #nz mu = #maxz mu
scoreboard players operation #nz mu -= #minz mu
scoreboard players add #nz mu 1
scoreboard players operation #cz mu = #minz mu
scoreboard players operation #total mu = #nx mu
scoreboard players operation #total mu *= #nz mu
function mugos:placement/init
execute if score #capacity mu < #teams mu run return run function mugos:placement/invalid
scoreboard players set #gen mu 1
tellraw @a [{text:"Ön yükleme başladı  •  ",color:"aqua"},{score:{name:"#total",objective:"mu"}},{text:" chunk"}]
