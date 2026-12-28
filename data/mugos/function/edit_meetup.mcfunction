execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 6
data modify storage mugos:ui form set value {"title":"Meetup","help":"Nether kapanır ve yüzeye çıkma süresi başlar. Süreleri Meetup cezası ekranından ayarla.","min":0,"max":175,"def":70,"back":9,"unit":"dk","note":""}
execute if score #auto mu matches 1 run data modify storage mugos:ui form.note set value "\nOtomatik ölçek bu değeri oyuncu sayısına göre seçiyor. Kaydederseniz otomatik ölçek kapanır."
scoreboard players operation #init mu = #meetup mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..-1 run scoreboard players set #init mu 0
execute if score #init mu matches 176.. run scoreboard players set #init mu 175
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
