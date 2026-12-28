# Readiness of the match: counts, checklist texts (l*), step marks (m*) and the next step.
execute store result score #online mu if entity @a[tag=mu_play]
execute store result score #noTeam mu if entity @a[tag=mu_play,team=]
scoreboard players operation #needed mu = #teams mu
scoreboard players operation #needed mu *= #players mu
execute store result storage mugos:ui view.online int 1 run scoreboard players get #online mu
execute store result storage mugos:ui view.needed int 1 run scoreboard players get #needed mu
execute store result storage mugos:ui view.noteam int 1 run scoreboard players get #noTeam mu
execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
function mugos:ui/area_text
scoreboard players set #ok2 mu 0
execute if score #online mu = #needed mu if score #noTeam mu matches 0 run scoreboard players set #ok2 mu 1
data modify storage mugos:ui view.l1 set value "Kurulmadı"
data modify storage mugos:ui view.mcl1 set value "red"
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.l1 set value "Kuruldu"
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.mcl1 set value "green"
data modify storage mugos:ui view.mcl2 set value "yellow"
execute if score #ok2 mu matches 1 run data modify storage mugos:ui view.mcl2 set value "green"
data modify storage mugos:ui view.mcl3 set value "red"
execute if score #gen mu matches 1 run data modify storage mugos:ui view.mcl3 set value "yellow"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.mcl3 set value "green"
data modify storage mugos:ui view.hint set value "Kadro tamam. Haritayı hazırlayabilirsiniz."
execute if score #noTeam mu matches 1.. run data modify storage mugos:ui view.hint set value "Takımsız oyuncular var. Takımları karıştırın veya listeden elle atayın."
execute if score #online mu < #needed mu run data modify storage mugos:ui view.hint set value "Seçili oyuncu az. Oyuncu ekleyin veya takım sayısını küçültün."
execute if score #online mu > #needed mu run data modify storage mugos:ui view.hint set value "Seçili oyuncu fazla. Oyuncu çıkarın veya takım sayısını büyütün."
execute if score #online mu matches 0 run data modify storage mugos:ui view.hint set value "Henüz oyuncu seçilmedi. Herkesi ekleyin veya listeden seçin."
# next step: 1 lobby, 2 players, 3 map, 4 start
scoreboard players set #step mu 4
execute unless score #ready mu matches 1 run scoreboard players set #step mu 3
execute unless score #ok2 mu matches 1 run scoreboard players set #step mu 2
execute unless score #lobby mu matches 1 run scoreboard players set #step mu 1
data modify storage mugos:ui view.m1 set value "1."
data modify storage mugos:ui view.mc1 set value "white"
data modify storage mugos:ui view.m2 set value "2."
data modify storage mugos:ui view.mc2 set value "white"
data modify storage mugos:ui view.m3 set value "3."
data modify storage mugos:ui view.mc3 set value "white"
data modify storage mugos:ui view.m4 set value "4."
data modify storage mugos:ui view.mc4 set value "white"
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.m1 set value "✓"
execute if score #lobby mu matches 1 run data modify storage mugos:ui view.mc1 set value "green"
execute if score #ok2 mu matches 1 run data modify storage mugos:ui view.m2 set value "✓"
execute if score #ok2 mu matches 1 run data modify storage mugos:ui view.mc2 set value "green"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.m3 set value "✓"
execute if score #ready mu matches 1 run data modify storage mugos:ui view.mc3 set value "green"
execute if score #step mu matches 1 run data modify storage mugos:ui view.m1 set value "▶"
execute if score #step mu matches 1 run data modify storage mugos:ui view.mc1 set value "gold"
execute if score #step mu matches 2 run data modify storage mugos:ui view.m2 set value "▶"
execute if score #step mu matches 2 run data modify storage mugos:ui view.mc2 set value "gold"
execute if score #step mu matches 3 run data modify storage mugos:ui view.m3 set value "▶"
execute if score #step mu matches 3 run data modify storage mugos:ui view.mc3 set value "gold"
execute if score #step mu matches 4 run data modify storage mugos:ui view.m4 set value "▶"
execute if score #step mu matches 4 run data modify storage mugos:ui view.mc4 set value "gold"
execute if score #step mu matches 1 run data modify storage mugos:ui view.step set value "Lobiyi kurun. Herkes gökyüzündeki platformda toplanır."
execute if score #step mu matches 2 run data modify storage mugos:ui view.step set value "Oyuncuları seçin ve takımlara dağıtın."
execute if score #step mu matches 3 run data modify storage mugos:ui view.step set value "Haritayı hazırlayın. Alan önceden yüklenir."
execute if score #step mu matches 3 if score #gen mu matches 1 run data modify storage mugos:ui view.step set value "Harita hazırlanıyor. Bitmesini bekleyin."
execute if score #step mu matches 4 run data modify storage mugos:ui view.step set value "Her şey hazır. Maçı başlatabilirsiniz."
execute if score #pending mu matches 1 run data modify storage mugos:ui view.step set value "Başlatma bekliyor. Kadro tamamlanınca devam eder."
data modify storage mugos:ui view.warn set value ""
execute if score #used mu matches 1 run data modify storage mugos:ui view.warn set value "\nBu dünyada daha önce maç oynandı. Yeni arazi için yeni dünya açın."
