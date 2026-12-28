execute unless score #hud mu matches 1 run return 0
execute store result score #size mu run worldborder get
scoreboard players operation #p mu = #pvpSec mu
scoreboard players operation #b mu = #delaySec mu
execute if score #shrinking mu matches 1 run scoreboard players operation #b mu = #endSec mu
scoreboard players operation #p mu -= #sec mu
execute if score #p mu matches ..0 run scoreboard players set #p mu 0
scoreboard players operation #pm mu = #p mu
scoreboard players operation #pm mu /= #sixty mu
scoreboard players operation #ps mu = #p mu
scoreboard players operation #ps mu %= #sixty mu
execute store result storage mugos:hud time.pm int 1 run scoreboard players get #pm mu
data modify storage mugos:hud time.pmz set value ""
execute if score #pm mu matches ..9 run data modify storage mugos:hud time.pmz set value "0"
execute store result storage mugos:hud time.ps int 1 run scoreboard players get #ps mu
data modify storage mugos:hud time.psz set value ""
execute if score #ps mu matches ..9 run data modify storage mugos:hud time.psz set value "0"
scoreboard players operation #b mu -= #sec mu
execute if score #b mu matches ..0 run scoreboard players set #b mu 0
scoreboard players operation #bm mu = #b mu
scoreboard players operation #bm mu /= #sixty mu
scoreboard players operation #bs mu = #b mu
scoreboard players operation #bs mu %= #sixty mu
execute store result storage mugos:hud time.bm int 1 run scoreboard players get #bm mu
data modify storage mugos:hud time.bmz set value ""
execute if score #bm mu matches ..9 run data modify storage mugos:hud time.bmz set value "0"
execute store result storage mugos:hud time.bs int 1 run scoreboard players get #bs mu
data modify storage mugos:hud time.bsz set value ""
execute if score #bs mu matches ..9 run data modify storage mugos:hud time.bsz set value "0"
function mugos:hud/clock with storage mugos:hud time
execute as @a at @s run function mugos:hud/player
