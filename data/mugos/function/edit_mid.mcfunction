execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 9
data modify storage mugos:ui form set value {"title":"Son 10 dakika genişliği","help":"İlk daralma bittiğinde kalan alan (blok).","min":20,"max":2000,"def":200,"back":10,"unit":"blok","note":""}
scoreboard players operation #init mu = #mid mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..19 run scoreboard players set #init mu 20
execute if score #init mu matches 2001.. run scoreboard players set #init mu 2000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
