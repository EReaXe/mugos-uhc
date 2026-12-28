execute if score #active mu matches 1 run return run function mugos:live
scoreboard players set @s mu_key 7
data modify storage mugos:ui form set value {"title":"Bağlantı süresi","help":"Oyundan düşen oyuncunun dönmek için kaç saniyesi olduğu.","min":30,"max":900,"def":300,"back":9,"unit":"sn","note":""}
scoreboard players operation #init mu = #grace mu
execute store result storage mugos:ui form.value int 1 run scoreboard players get #init mu
execute if score #init mu matches ..29 run scoreboard players set #init mu 30
execute if score #init mu matches 901.. run scoreboard players set #init mu 900
execute store result storage mugos:ui form.init int 1 run scoreboard players get #init mu
function mugos:ui/form_slider with storage mugos:ui form
