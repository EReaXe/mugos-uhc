execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 12
data modify storage mugos:ui form set value {"title":"Merkez X","help":"Haritanın merkez koordinatı.","min":-29000000,"max":29000000,"def":0,"back":10,"unit":"","note":""}
scoreboard players operation #init mu = #x mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..-29000001 run scoreboard players set #init mu -29000000
execute if score #init mu matches 29000001.. run scoreboard players set #init mu 29000000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_text with storage mugos:ui form
