$scoreboard players set #limit mu $(limit)
$scoreboard players set #pvp mu $(pvp)
$scoreboard players set #delay mu $(delay)
$scoreboard players set #meetup mu $(meetup)
function mugos:config/derive
scoreboard players operation #duration mu = #limit mu
scoreboard players remove #duration mu 10
scoreboard players operation #duration mu -= #delay mu
