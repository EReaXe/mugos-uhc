execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 5
data modify storage mugos:ui form set value {"title":"Maç süresi","help":"Maçın kesin bitiş dakikası. Ani ölüm son 5 dakikada, son daralma son 10 dakikada başlar.","min":20,"max":180,"def":90,"back":9,"unit":"dk","note":""}
execute if score #auto mu matches 1 run data modify storage mugos:ui form.note set value "\nOtomatik ölçek bu değeri oyuncu sayısına göre seçiyor. Kaydederseniz otomatik ölçek kapanır."
scoreboard players operation #init mu = #limit mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..19 run scoreboard players set #init mu 20
execute if score #init mu matches 181.. run scoreboard players set #init mu 180
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
