scoreboard players set #settle mu 0
execute as @a run function mugos:launch/unlock
effect clear @a[tag=mu_alive] minecraft:resistance
$execute if score #shield mu matches 1.. run effect give @a[tag=mu_alive] minecraft:resistance $(shield) 4 true
time set day
function mugos:messages/start
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
title @a subtitle {text:"Mugo's UHC",color:"gold"}
title @a title {text:"BAŞLA!",color:"gold",bold:true}
function mugos:events
function mugos:tournament/display
function mugos:board/update
