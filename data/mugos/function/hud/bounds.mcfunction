# Onda bir blok cinsinden güvenli yarıçap. Uyarı mesafesi genişliğin %10’u, en çok 20 blok.
scoreboard players set #five mu 5
scoreboard players operation #hud_safe mu = #size mu
scoreboard players operation #hud_safe mu *= #five mu
scoreboard players set #warnDist mu 200
scoreboard players operation #warnDist mu < #size mu
scoreboard players operation #hud_safe mu -= #warnDist mu
scoreboard players operation #hud_minx mu = #x mu
scoreboard players operation #hud_minx mu *= #ten mu
scoreboard players operation #hud_maxx mu = #hud_minx mu
scoreboard players operation #hud_minx mu -= #hud_safe mu
scoreboard players operation #hud_maxx mu += #hud_safe mu
scoreboard players operation #hud_minz mu = #z mu
scoreboard players operation #hud_minz mu *= #ten mu
scoreboard players operation #hud_maxz mu = #hud_minz mu
scoreboard players operation #hud_minz mu -= #hud_safe mu
scoreboard players operation #hud_maxz mu += #hud_safe mu
