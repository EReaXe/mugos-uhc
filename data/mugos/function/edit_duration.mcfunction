execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 3
data modify storage mugos:ui form set value {"title":"Daralma süresi","help":"İlk daralmanın kaç dakika süreceği. Finalden 10 dakika önce bitecek şekilde kısalabilir.","min":0,"max":120,"def":45,"back":9,"unit":"dk","note":""}
execute if score #auto mu matches 1 run data modify storage mugos:ui form.note set value "\nOtomatik ölçek bu değeri oyuncu sayısına göre seçiyor. Kaydederseniz otomatik ölçek kapanır."
scoreboard players operation #init mu = #duration mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..-1 run scoreboard players set #init mu 0
execute if score #init mu matches 121.. run scoreboard players set #init mu 120
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
