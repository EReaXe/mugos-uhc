execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 14
data modify storage mugos:ui form set value {"title":"Takımlar arası mesafe","help":"İki takımın başlangıç noktaları arasındaki en az mesafe (blok).","min":1,"max":20000,"def":350,"back":10,"unit":"","note":""}
scoreboard players operation #init mu = #gap mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..0 run scoreboard players set #init mu 1
execute if score #init mu matches 20001.. run scoreboard players set #init mu 20000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_text with storage mugos:ui form
