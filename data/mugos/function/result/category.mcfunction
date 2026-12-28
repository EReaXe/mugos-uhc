scoreboard players set #best mu -2147483648
data modify storage mugos:game names set value []
data modify storage mugos:game queue set from storage mugos:game roster
$data modify storage mugos:game cat set value {obj:"$(obj)",sign:$(sign)}
execute if data storage mugos:game queue[0] run function mugos:result/cat_next
$data modify storage mugos:game show set value {label:"$(label)",unit:"$(unit)",key:"$(key)",a:0,b:0,z:""}
$scoreboard players set #sign mu $(sign)
$scoreboard players set #div mu $(div)
scoreboard players operation #best mu *= #sign mu
$execute if score #sign mu matches 1 if score #best mu matches ..0 run return run tellraw @a [{text:"$(label)  ",color:"gray"},{text:"yok",color:"dark_gray"}]
scoreboard players operation #best mu /= #div mu
$function mugos:result/$(kind)
