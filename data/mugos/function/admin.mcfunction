execute unless entity @s[tag=mu_admin] run return run tellraw @s {text:"Panel erişimi için yetkili olarak /tag @s add mu_admin yazın.",color:"yellow"}
function mugos:config/scale
execute if score #active mu matches 1 run return run function mugos:live
execute store result score #online mu if entity @a[tag=mu_play]
execute store result score #noTeam mu if entity @a[tag=mu_play,team=]
scoreboard players operation #needed mu = #teams mu
scoreboard players operation #needed mu *= #players mu
execute store result storage mugos:ui view.online int 1 run scoreboard players get #online mu
execute store result storage mugos:ui view.needed int 1 run scoreboard players get #needed mu
execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
data modify storage mugos:ui view.m1 set value "1."
data modify storage mugos:ui view.mc1 set value "yellow"
data modify storage mugos:ui view.m2 set value "2."
data modify storage mugos:ui view.mc2 set value "yellow"
data modify storage mugos:ui view.m3 set value "3."
data modify storage mugos:ui view.mc3 set value "yellow"
scoreboard players set #ok2 mu 0
execute if score #online mu = #needed mu if score #noTeam mu matches 0 run scoreboard players set #ok2 mu 1
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.m1 set value "✓"
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.mc1 set value "green"
execute if score #ok2 mu matches 1 run data modify storage mugos:ui view.m2 set value "✓"
execute if score #ok2 mu matches 1 run data modify storage mugos:ui view.mc2 set value "green"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.m3 set value "✓"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.mc3 set value "green"
function mugos:ui/area_text
data modify storage mugos:ui view.step set value "Her şey hazır. Maçı başlatabilirsiniz."
execute unless score #ready mu matches 1 run data modify storage mugos:ui view.step set value "Sıradaki adım: haritayı hazırlayın."
execute if score #gen mu matches 1 run data modify storage mugos:ui view.step set value "Harita hazırlanıyor. Bu sırada takımları düzenleyebilirsiniz."
execute if score #noTeam mu matches 1.. run data modify storage mugos:ui view.step set value "Sıradaki adım: takımsız oyuncular var. Takımları karıştırın veya elle atayın."
execute unless score #online mu = #needed mu run data modify storage mugos:ui view.step set value "Sıradaki adım: katılacak oyuncuları seçin."
execute unless score #lobby mu matches 1 run data modify storage mugos:ui view.step set value "Sıradaki adım: lobiyi kurun."
execute if score #used mu matches 1 run data modify storage mugos:ui view.step set value "Bu dünyada daha önce maç oynandı. Yeni bir seed için yeni dünya açın."
function mugos:ui/admin with storage mugos:ui view
