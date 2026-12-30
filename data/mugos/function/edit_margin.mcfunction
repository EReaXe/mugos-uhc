execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 20
function mugos:config/spacing
data modify storage mugos:ui form set value {"title":"Sınır payı","help":"Başlangıç noktaları ile sınır arasındaki en az mesafe.","min":1,"max":20000,"back":10,"unit":"blok","note":" Kaydet ile sabitlenir. Varsayılana dön ile otomatik ayarlanır."}
execute store result storage mugos:ui form.def int 1 run scoreboard players get #suggestMargin mu
scoreboard players operation #init mu = #margin mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..0 run scoreboard players set #init mu 1
execute if score #init mu matches 20001.. run scoreboard players set #init mu 20000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_text with storage mugos:ui form
