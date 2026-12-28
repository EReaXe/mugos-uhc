$scoreboard players operation #hp mu = #$(id) mu_real
scoreboard players add #hp mu 99
scoreboard players operation #hp mu /= #hundred mu
$execute if score #$(id) mu_away matches -1 run return run tellraw @s [{text:"$(player)",color:"gray"},{text:"  elendi",color:"red"},{text:"  ⚔ ",color:"gray"},{score:{name:"#$(id)",objective:"mu_kill"}}]
$execute if score #$(id) mu_npc matches 1 run return run tellraw @s [{text:"$(player)",color:"white"},{text:"  ❤ ",color:"red"},{score:{name:"#hp",objective:"mu"}},{text:"  ⚔ ",color:"gray"},{score:{name:"#$(id)",objective:"mu_kill"}},{text:"  bağlantı yok",color:"yellow"}]
$tellraw @s [{text:"$(player)",color:"white"},{text:"  ❤ ",color:"red"},{score:{name:"#hp",objective:"mu"}},{text:"  ⚔ ",color:"gray"},{score:{name:"#$(id)",objective:"mu_kill"}}]
