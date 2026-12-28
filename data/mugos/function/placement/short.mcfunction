scoreboard players set #ready mu 0
execute if score #active mu matches 0 if score #countdown mu matches 0 if score #launch mu matches 0 if score #retry mu matches ..1 run return run function mugos:placement/retry
scoreboard players set #armed mu 0
scoreboard players set #retry mu 0
tellraw @a[tag=mu_admin] [{text:"Güvenli başlangıç yetersiz. Bulunan ",color:"red"},{score:{name:"#sites",objective:"mu"}},{text:". Alanı büyütün veya merkezi değiştirin."}]
