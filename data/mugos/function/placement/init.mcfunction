data modify storage mugos:gen sites set value []
scoreboard players set #sites mu 0
scoreboard players set #sea mu 0
scoreboard players set #sampled mu 0
scoreboard players set #peaks mu 0
scoreboard players set #plain mu 0
scoreboard players operation #ggap mu = #gap mu
scoreboard players operation #gmargin mu = #margin mu
scoreboard players operation #gcheck mu = #checkCenter mu
scoreboard players set #four mu 4
scoreboard players set #eight mu 8
scoreboard players operation #pad mu = #gap mu
scoreboard players add #pad mu 5
scoreboard players operation #pad mu /= #two mu
scoreboard players operation #pad mu > #margin mu
# Normal tarama merkezden 5 blok sapabilir. Dar alanlarda doğrudan 8 blok aralıklı örnekle.
scoreboard players set #compact mu 0
function mugos:placement/grid {offset:5,window:32}
execute if score #capacity mu < #teams mu run scoreboard players set #compact mu 1
execute if score #compact mu matches 1 run scoreboard players remove #pad mu 5
execute if score #compact mu matches 1 run function mugos:placement/grid {offset:0,window:8}
execute if score #capacity mu < #teams mu run return 0
scoreboard players operation #cell mu = #width mu
scoreboard players operation #cell mu /= #grid mu
scoreboard players operation #high mu = #cell mu
scoreboard players operation #high mu -= #pad mu
scoreboard players operation #usable mu = #grid mu
scoreboard players operation #usable mu *= #cell mu
scoreboard players operation #originX mu = #gx mu
scoreboard players operation #originZ mu = #gz mu
scoreboard players operation #originX mu -= #half mu
scoreboard players operation #originZ mu -= #half mu
scoreboard players set #neg mu -1
scoreboard players set #cell0 mu 0
scoreboard players set #cell1 mu 0
scoreboard players set #cell2 mu 0
scoreboard players set #cell3 mu 0
scoreboard players set #cell4 mu 0
scoreboard players set #cell5 mu 0
scoreboard players set #cell6 mu 0
scoreboard players set #cell7 mu 0
scoreboard players set #cell8 mu 0
scoreboard players set #cell9 mu 0
scoreboard players set #cell10 mu 0
scoreboard players set #cell11 mu 0
scoreboard players set #cell12 mu 0
scoreboard players set #cell13 mu 0
scoreboard players set #cell14 mu 0
scoreboard players set #cell15 mu 0
scoreboard players set #cell16 mu 0
scoreboard players set #cell17 mu 0
scoreboard players set #cell18 mu 0
scoreboard players set #cell19 mu 0
scoreboard players set #cell20 mu 0
scoreboard players set #cell21 mu 0
scoreboard players set #cell22 mu 0
scoreboard players set #cell23 mu 0
scoreboard players set #cell24 mu 0
scoreboard players set #cell25 mu 0
scoreboard players set #cell26 mu 0
scoreboard players set #cell27 mu 0
scoreboard players set #cell28 mu 0
scoreboard players set #cell29 mu 0
scoreboard players set #cell30 mu 0
scoreboard players set #cell31 mu 0
scoreboard players set #cell32 mu 0
scoreboard players set #cell33 mu 0
scoreboard players set #cell34 mu 0
scoreboard players set #cell35 mu 0
scoreboard players set #cell36 mu 0
scoreboard players set #cell37 mu 0
scoreboard players set #cell38 mu 0
scoreboard players set #cell39 mu 0
scoreboard players set #cell40 mu 0
scoreboard players set #cell41 mu 0
scoreboard players set #cell42 mu 0
scoreboard players set #cell43 mu 0
scoreboard players set #cell44 mu 0
scoreboard players set #cell45 mu 0
scoreboard players set #cell46 mu 0
scoreboard players set #cell47 mu 0
scoreboard players set #cell48 mu 0
scoreboard players set #cell49 mu 0
scoreboard players set #cell50 mu 0
scoreboard players set #cell51 mu 0
scoreboard players set #cell52 mu 0
scoreboard players set #cell53 mu 0
scoreboard players set #cell54 mu 0
scoreboard players set #cell55 mu 0
scoreboard players set #cell56 mu 0
scoreboard players set #cell57 mu 0
scoreboard players set #cell58 mu 0
scoreboard players set #cell59 mu 0
scoreboard players set #cell60 mu 0
scoreboard players set #cell61 mu 0
scoreboard players set #cell62 mu 0
scoreboard players set #cell63 mu 0
