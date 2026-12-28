execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 17
data modify storage mugos:ui form set value {"title":"Takım başına oyuncu","help":"Her takımdaki oyuncu sayısı.","min":1,"max":8,"def":2,"back":6,"unit":"oyuncu","note":""}
execute if score #auto mu matches 1 run data modify storage mugos:ui form.note set value "\nOtomatik ölçek bu değeri oyuncu sayısına göre seçiyor. Kaydederseniz otomatik ölçek kapanır."
scoreboard players operation #init mu = #players mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..0 run scoreboard players set #init mu 1
execute if score #init mu matches 9.. run scoreboard players set #init mu 8
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
