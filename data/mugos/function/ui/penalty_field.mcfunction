execute if score #active mu matches 1 run return run function mugos:live
execute if score #armed mu matches 1 run return run function mugos:ui/progress
execute if score @s mu_key matches 18 run data modify storage mugos:ui form set value {"name":"rise","title":"İlk çıkış","help":"Meetup başladığında yer altında olanlara tanınan süre.","min":10,"max":300,"def":60,"back":310,"unit":"sn","note":""}
execute if score @s mu_key matches 19 run data modify storage mugos:ui form set value {"name":"reenter","title":"Tekrar giriş","help":"Yüzeye çıktıktan sonra yer altına yeniden girenlere tanınan süre.","min":1,"max":120,"def":15,"back":310,"unit":"sn","note":""}
$function mugos:ui/penalty_$(mode) with storage mugos:ui form
