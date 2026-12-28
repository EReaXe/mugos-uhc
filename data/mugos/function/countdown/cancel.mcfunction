scoreboard players set #countdown mu 0
scoreboard players set #armed mu 0
tag @a remove mu_counted
title @a reset
tellraw @a {text:"Geri sayım durdu. Kadro, alan ve yönetici bağlantısını kontrol edin.",color:"yellow"}
