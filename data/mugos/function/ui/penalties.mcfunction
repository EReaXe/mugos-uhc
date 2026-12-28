execute if score #active mu matches 1 run return run function mugos:live
execute store result storage mugos:ui view.rise int 1 run scoreboard players get #rise mu
execute store result storage mugos:ui view.reenter int 1 run scoreboard players get #reenter mu
execute store result storage mugos:ui view.mild int 1 run scoreboard players get #mild mu
execute store result storage mugos:ui view.harder int 1 run scoreboard players get #harder mu
execute store result storage mugos:ui view.hitA int 1 run scoreboard players get #hitA mu
execute store result storage mugos:ui view.hitB int 1 run scoreboard players get #hitB mu
execute store result storage mugos:ui view.hitC int 1 run scoreboard players get #hitC mu
function mugos:ui/penalties_show with storage mugos:ui view
