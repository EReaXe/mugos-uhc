execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 4
data modify storage mugos:ui form set value {"title":"Başlangıç koruması","help":"Maç başında hasar almama süresi.","min":0,"max":120,"def":30,"back":9,"unit":"sn","note":""}
scoreboard players operation #init mu = #shield mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..-1 run scoreboard players set #init mu 0
execute if score #init mu matches 121.. run scoreboard players set #init mu 120
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
