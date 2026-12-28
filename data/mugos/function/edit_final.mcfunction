execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 11
data modify storage mugos:ui form set value {"title":"Final genişliği","help":"Final boyunca sabit kalan alan (blok).","min":1,"max":500,"def":1,"back":10,"unit":"blok","note":""}
scoreboard players operation #init mu = #final mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..0 run scoreboard players set #init mu 1
execute if score #init mu matches 501.. run scoreboard players set #init mu 500
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
