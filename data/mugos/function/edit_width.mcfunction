execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 8
data modify storage mugos:ui form set value {"title":"Başlangıç genişliği","help":"Haritanın kenar uzunluğu (blok).","min":100,"max":50000,"def":2000,"back":10,"unit":"","note":""}
execute if score #auto mu matches 1 run data modify storage mugos:ui form.note set value "\nOtomatik ölçek bu değeri oyuncu sayısına göre seçiyor. Kaydederseniz otomatik ölçek kapanır."
scoreboard players operation #init mu = #width mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..99 run scoreboard players set #init mu 100
execute if score #init mu matches 50001.. run scoreboard players set #init mu 50000
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_text with storage mugos:ui form
