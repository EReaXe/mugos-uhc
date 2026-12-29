execute as @a[tag=mu_alive] at @s if dimension minecraft:overworld unless block ~ ~ ~ minecraft:end_portal unless block ~ ~ ~ minecraft:nether_portal run function mugos:restrict/remember
scoreboard players operation #next mu = #limitSec mu
data modify storage mugos:hud time.event set value "Final"
execute if score #suddenSec mu > #sec mu if score #suddenSec mu <= #next mu run data modify storage mugos:hud time.event set value "Ani ölüm"
execute if score #suddenSec mu > #sec mu run scoreboard players operation #next mu < #suddenSec mu
execute if score #midSec mu > #sec mu if score #midSec mu <= #next mu run data modify storage mugos:hud time.event set value "Son daralma"
execute if score #midSec mu > #sec mu run scoreboard players operation #next mu < #midSec mu
execute if score #meetupSec mu > #sec mu if score #meetupSec mu <= #next mu run data modify storage mugos:hud time.event set value "Meetup"
execute if score #meetupSec mu > #sec mu run scoreboard players operation #next mu < #meetupSec mu
execute if score #shrinking mu matches 0 if score #delaySec mu > #sec mu if score #delaySec mu <= #next mu run data modify storage mugos:hud time.event set value "Daralma"
execute if score #shrinking mu matches 0 if score #delaySec mu > #sec mu run scoreboard players operation #next mu < #delaySec mu
execute if score #combat mu matches 0 if score #pvpSec mu > #sec mu if score #pvpSec mu <= #next mu run data modify storage mugos:hud time.event set value "PvP"
execute if score #combat mu matches 0 if score #pvpSec mu > #sec mu run scoreboard players operation #next mu < #pvpSec mu
execute if score #shield mu > #sec mu if score #shield mu <= #next mu run data modify storage mugos:hud time.event set value "Koruma sonu"
execute if score #shield mu > #sec mu run scoreboard players operation #next mu < #shield mu
scoreboard players operation #next mu -= #sec mu
scoreboard players operation #remain mu = #limitSec mu
scoreboard players operation #remain mu -= #sec mu
execute if score #sec mu >= #limitSec mu run scoreboard players set #remain mu 0
execute if score #sec mu >= #limitSec mu run scoreboard players set #next mu 0
execute if score #sec mu >= #limitSec mu run data modify storage mugos:hud time.event set value "Final sürüyor"
scoreboard players operation #nextm mu = #next mu
scoreboard players operation #nextm mu /= #sixty mu
scoreboard players operation #nexts mu = #next mu
scoreboard players operation #nexts mu %= #sixty mu
execute store result storage mugos:hud time.nextm int 1 run scoreboard players get #nextm mu
data modify storage mugos:hud time.nextmz set value ""
execute if score #nextm mu matches ..9 run data modify storage mugos:hud time.nextmz set value "0"
execute store result storage mugos:hud time.nexts int 1 run scoreboard players get #nexts mu
data modify storage mugos:hud time.nextsz set value ""
execute if score #nexts mu matches ..9 run data modify storage mugos:hud time.nextsz set value "0"
scoreboard players operation #secm mu = #sec mu
scoreboard players operation #secm mu /= #sixty mu
scoreboard players operation #secs mu = #sec mu
scoreboard players operation #secs mu %= #sixty mu
execute store result storage mugos:hud time.secm int 1 run scoreboard players get #secm mu
data modify storage mugos:hud time.secmz set value ""
execute if score #secm mu matches ..9 run data modify storage mugos:hud time.secmz set value "0"
execute store result storage mugos:hud time.secs int 1 run scoreboard players get #secs mu
data modify storage mugos:hud time.secsz set value ""
execute if score #secs mu matches ..9 run data modify storage mugos:hud time.secsz set value "0"
scoreboard players operation #remainm mu = #remain mu
scoreboard players operation #remainm mu /= #sixty mu
scoreboard players operation #remains mu = #remain mu
scoreboard players operation #remains mu %= #sixty mu
execute store result storage mugos:hud time.remainm int 1 run scoreboard players get #remainm mu
data modify storage mugos:hud time.remainmz set value ""
execute if score #remainm mu matches ..9 run data modify storage mugos:hud time.remainmz set value "0"
execute store result storage mugos:hud time.remains int 1 run scoreboard players get #remains mu
data modify storage mugos:hud time.remainsz set value ""
execute if score #remains mu matches ..9 run data modify storage mugos:hud time.remainsz set value "0"
execute if score #boss mu matches 1 run bossbar set mugos:next players @a
execute if score #boss mu matches 1 store result bossbar mugos:next max run scoreboard players get #limitSec mu
execute if score #boss mu matches 1 store result bossbar mugos:next value run scoreboard players get #remain mu
execute store result score #size mu run worldborder get
scoreboard players operation #radius mu = #size mu
scoreboard players operation #radius mu /= #two mu
execute if score #boss mu matches 1 run function mugos:tournament/banner with storage mugos:hud time
function mugos:hud/update
