execute if score #active mu matches 1 run return run function mugos:live
execute if score #armed mu matches 1 run return run function mugos:ui/progress
execute if score @s mu_key matches 18 run data modify storage mugos:ui form set value {"name":"rise","title":"İlk çıkış","help":"Meetup başladığında yer altında olanlara tanınan süre.","min":10,"max":300,"def":60,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 19 run data modify storage mugos:ui form set value {"name":"reenter","title":"Tekrar giriş","help":"Yüzeye çıktıktan sonra yer altına yeniden girenlere tanınan süre.","min":1,"max":120,"def":15,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 20 run data modify storage mugos:ui form set value {"name":"mild","title":"1. aşama","help":"Yarım kalplik hasar aşamasının süresi.","min":1,"max":180,"def":30,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 21 run data modify storage mugos:ui form set value {"name":"harder","title":"2. aşama","help":"Bir kalplik hasarın son aşamaya kadar süreceği zaman.","min":1,"max":180,"def":30,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 22 run data modify storage mugos:ui form set value {"name":"hitA","title":"1. aralık","help":"İlk aşamada kaç saniyede bir yarım kalp hasar verilir?","min":1,"max":30,"def":5,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 23 run data modify storage mugos:ui form set value {"name":"hitB","title":"2. aralık","help":"İkinci aşamada kaç saniyede bir 1 kalp hasar verilir?","min":1,"max":30,"def":3,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 24 run data modify storage mugos:ui form set value {"name":"hitC","title":"3. aralık","help":"Son aşamada kaç saniyede bir 1 kalp hasar verilir?","min":1,"max":30,"def":1,"back":310,"unit":"sn","note":""}
$function mugos:ui/penalty_$(mode) with storage mugos:ui form
