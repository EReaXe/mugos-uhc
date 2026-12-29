# penalty bu saniyeyi de sayacağı için bir saniye geriden başlat.
scoreboard players set @s mu_depth -1
$scoreboard players operation @s mu_depth -= #$(duration) mu
$execute unless score #$(duration) mu matches 30 if entity @s[type=minecraft:player] run tellraw @s [{text:"Yüzeye çık! Parlamaya kalan süre ",color:"yellow"},{score:{name:"#$(duration)",objective:"mu"}},{text:" saniye."}]
