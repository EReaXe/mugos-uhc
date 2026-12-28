scoreboard players set #stage mu 3
scoreboard players operation #endSec mu = #limitSec mu
$worldborder set $(final) $(lastTime)s
title @a title {text:"Ani ölüm",color:"red"}
tellraw @a {text:"Ani ölüm başladı! Finale 5 dakika.",color:"red"}
