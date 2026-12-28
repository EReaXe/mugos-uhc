execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 10
data modify storage mugos:ui form set value {"title":"Ani ölüm genişliği","help":"Son 5 dakikaya girerken kalan alan (blok).","min":5,"max":1000,"def":100,"back":10,"unit":"blok","note":""}
scoreboard players operation #init mu = #late mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..4 run scoreboard players set #init mu 5
execute if score #init mu matches 1001.. run scoreboard players set #init mu 1000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
