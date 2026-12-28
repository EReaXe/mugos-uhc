$scoreboard players operation #v mu = #$(id) $(obj)
$scoreboard players set #sign mu $(sign)
scoreboard players operation #v mu *= #sign mu
execute if score #v mu > #best mu run data modify storage mugos:game names set value []
execute if score #v mu >= #best mu run data modify storage mugos:game names append from storage mugos:game queue[0].name
scoreboard players operation #best mu > #v mu
