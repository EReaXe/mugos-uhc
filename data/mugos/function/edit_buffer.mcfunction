execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 15
data modify storage mugos:ui form set value {"title":"Sınır toleransı","help":"Sınırın kaç blok dışına kadar hasar alınmayacağı.","min":0,"max":100,"def":0,"back":10,"unit":"blok","note":""}
scoreboard players operation #init mu = #buffer mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..-1 run scoreboard players set #init mu 0
execute if score #init mu matches 101.. run scoreboard players set #init mu 100
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
