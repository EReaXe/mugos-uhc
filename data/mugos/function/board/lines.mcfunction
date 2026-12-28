$scoreboard players display name b.1 mu_b$(n) [{text:"Süre  ",color:"gray"},{text:"$(secmz)$(secm):$(secsz)$(secs)",color:"white"}]
$scoreboard players display name b.2 mu_b$(n) [{text:"PvP  ",color:"gray"},{text:"$(pvp)",color:"gold"}]
$scoreboard players display name b.3 mu_b$(n) [{text:"Hayatta  ",color:"gray"},{text:"$(souls) oyuncu, $(left) takım",color:"white"}]
$scoreboard players display name b.4 mu_b$(n) [{text:"Sınır  ",color:"gray"},{text:"±$(half)",color:"aqua"}]
$execute if score #sec mu < #limitSec mu run scoreboard players display name b.5 mu_b$(n) [{text:"$(event)  ",color:"gray"},{text:"$(nextmz)$(nextm):$(nextsz)$(nexts)",color:"yellow"}]
$execute if score #sec mu >= #limitSec mu run scoreboard players display name b.5 mu_b$(n) {text:"Final sürüyor",color:"gold"}
