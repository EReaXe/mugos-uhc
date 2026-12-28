execute if score #banApple mu matches 1 store success score @s mu_block run clear @s minecraft:enchanted_golden_apple
execute if score #banApple mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Büyülü altın elma turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
execute if score #banTotem mu matches 1 store success score @s mu_block run clear @s minecraft:totem_of_undying
execute if score #banTotem mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Ölümsüzlük totemi turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
execute if score #banPotion mu matches 1 store success score @s mu_block run clear @s minecraft:potion[minecraft:potion_contents~{potions:["minecraft:regeneration","minecraft:strong_regeneration","minecraft:long_regeneration"]}]
execute if score #banPotion mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Yenilenme iksiri turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
execute if score #banPotion mu matches 1 store success score @s mu_block run clear @s minecraft:splash_potion[minecraft:potion_contents~{potions:["minecraft:regeneration","minecraft:strong_regeneration","minecraft:long_regeneration"]}]
execute if score #banPotion mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Yenilenme iksiri turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
execute if score #banPotion mu matches 1 store success score @s mu_block run clear @s minecraft:lingering_potion[minecraft:potion_contents~{potions:["minecraft:regeneration","minecraft:strong_regeneration","minecraft:long_regeneration"]}]
execute if score #banPotion mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Yenilenme iksiri turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
execute if score #banStew mu matches 1 store success score @s mu_block run clear @s minecraft:suspicious_stew[minecraft:suspicious_stew_effects=[{id:"minecraft:regeneration",duration:140}]]
execute if score #banStew mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Yenilenme güveci turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
execute if score #banMace mu matches 1 store success score @s mu_block run clear @s minecraft:mace
execute if score #banMace mu matches 1 if score @s mu_block matches 1 run tellraw @s {text:"Gürz turnuva kuralı nedeniyle kaldırıldı.",color:"red"}
