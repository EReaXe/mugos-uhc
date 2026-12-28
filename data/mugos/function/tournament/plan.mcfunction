scoreboard players operation #meetupSec mu = #meetup mu
scoreboard players operation #meetupSec mu *= #sixty mu
scoreboard players operation #limitSec mu = #limit mu
scoreboard players operation #limitSec mu *= #sixty mu
scoreboard players operation #suddenSec mu = #sudden mu
scoreboard players operation #suddenSec mu *= #sixty mu
scoreboard players operation #midSec mu = #limitSec mu
scoreboard players remove #midSec mu 600
scoreboard players operation #room mu = #midSec mu
scoreboard players operation #room mu -= #delaySec mu
scoreboard players operation #durationSec mu < #room mu
scoreboard players operation #lateTime mu = #suddenSec mu
scoreboard players operation #lateTime mu -= #midSec mu
scoreboard players operation #lastTime mu = #limitSec mu
scoreboard players operation #lastTime mu -= #suddenSec mu
execute store result storage mugos:game settings.lateTime int 1 run scoreboard players get #lateTime mu
execute store result storage mugos:game settings.lastTime int 1 run scoreboard players get #lastTime mu
execute store result storage mugos:game settings.late int 1 run scoreboard players get #late mu
execute store result storage mugos:game settings.mid int 1 run scoreboard players get #mid mu
