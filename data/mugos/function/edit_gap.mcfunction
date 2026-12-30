execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 14
function mugos:config/spacing
data modify storage mugos:ui form set value {"title":"Takım mesafesi","help":"Takımların başlangıçları arasındaki en az mesafe.","min":1,"max":20000,"back":10,"unit":"blok","note":" Kaydet ile sabitlenir. Varsayılana dön ile otomatik ayarlanır."}
execute store result storage mugos:ui form.def int 1 run scoreboard players get #suggestGap mu
scoreboard players operation #init mu = #gap mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..0 run scoreboard players set #init mu 1
execute if score #init mu matches 20001.. run scoreboard players set #init mu 20000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_text with storage mugos:ui form
