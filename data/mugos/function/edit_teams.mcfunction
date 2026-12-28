execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 16
data modify storage mugos:ui form set value {"title":"Takım sayısı","help":"Maça katılacak takım sayısı.","min":2,"max":12,"def":12,"back":6,"unit":"takım","note":""}
execute if score #auto mu matches 1 run data modify storage mugos:ui form.note set value "\nOtomatik ölçek bu değeri oyuncu sayısına göre seçiyor. Kaydederseniz otomatik ölçek kapanır."
scoreboard players operation #init mu = #teams mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..1 run scoreboard players set #init mu 2
execute if score #init mu matches 13.. run scoreboard players set #init mu 12
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
