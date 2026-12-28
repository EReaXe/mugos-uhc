# Live match data for the admin and player pages.
data modify storage mugos:ui view.clock set value "00:00"
data modify storage mugos:ui view.remain set value "Finale --:-- kaldı"
data modify storage mugos:ui view.event set value "Başlangıç"
data modify storage mugos:ui view.next set value "00:00"
execute if data storage mugos:hud time.remainsz run function mugos:ui/match_time with storage mugos:hud time
data modify storage mugos:ui view.state set value "Kapalı"
data modify storage mugos:ui view.mcstate set value "green"
execute if score #combat mu matches 1 run data modify storage mugos:ui view.state set value "Açık"
execute if score #combat mu matches 1 run data modify storage mugos:ui view.mcstate set value "red"
execute store result storage mugos:ui view.left int 1 run scoreboard players get #left mu
execute store result storage mugos:ui view.souls int 1 run scoreboard players get #souls mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute in minecraft:overworld store result score #size mu run worldborder get
execute store result storage mugos:ui view.size int 1 run scoreboard players get #size mu
scoreboard players operation #radius mu = #size mu
scoreboard players operation #radius mu /= #two mu
execute store result storage mugos:ui view.radius int 1 run scoreboard players get #radius mu
execute store result storage mugos:ui view.target int 1 run scoreboard players get #mid mu
execute if score #stage mu matches 2 run execute store result storage mugos:ui view.target int 1 run scoreboard players get #late mu
execute if score #stage mu matches 3 run execute store result storage mugos:ui view.target int 1 run scoreboard players get #final mu
