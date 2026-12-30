scoreboard players set #armed mu 0
scoreboard players set #retry mu 0
tellraw @a[tag=mu_admin] [{text:"Harita çok dar. ",color:"red"},{score:{name:"#width",objective:"mu"}},{text:" blokta en fazla "},{score:{name:"#capacity",objective:"mu"}},{text:" takım için yer var. Gereken "},{score:{name:"#teams",objective:"mu"}},{text:"."}]
execute if score #manualGap mu matches 1 run tellraw @a[tag=mu_admin] [{text:"Takım mesafesini azaltın veya Varsayılana dön ile otomatiğe alın. Önerilen ",color:"yellow"},{score:{name:"#suggestGap",objective:"mu"}},{text:" blok."}]
execute if score #manualMargin mu matches 1 run tellraw @a[tag=mu_admin] [{text:"Sınır payını azaltın veya Varsayılana dön ile otomatiğe alın. Önerilen ",color:"yellow"},{score:{name:"#suggestMargin",objective:"mu"}},{text:" blok."}]
tellraw @a[tag=mu_admin] {text:"Harita ve sınır menüsünden başlangıç genişliğini de artırabilirsiniz.",color:"yellow"}
