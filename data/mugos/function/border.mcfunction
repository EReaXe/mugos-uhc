scoreboard players operation #endSec mu = #sec mu
scoreboard players operation #endSec mu += #durationSec mu
scoreboard players set #shrinking mu 1
scoreboard players set #stage mu 1
$execute if score #duration mu matches 0 run worldborder set $(mid)
$execute if score #duration mu matches 1.. run worldborder set $(mid) $(durationSec)s
tellraw @a {text:"Dünya sınırı daralmaya başladı!",color:"gold"}
