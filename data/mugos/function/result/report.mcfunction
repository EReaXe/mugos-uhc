tellraw @a {text:"━━━━━━  Maç sonucu  ━━━━━━",color:"gold"}
execute if score #win mu matches 0 run tellraw @a {text:"Sonuç  Berabere",color:"yellow"}
execute if score #win mu matches 1 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t1",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 2 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t2",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 3 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t3",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 4 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t4",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 5 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t5",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 6 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t6",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 7 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t7",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 8 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t8",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 9 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t9",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 10 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t10",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 11 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t11",interpret:true,color:"white",bold:true}]
execute if score #win mu matches 12 run tellraw @a [{text:"Kazanan  ",color:"yellow"},{storage:"mugos:ui",nbt:"view.t12",interpret:true,color:"white",bold:true}]
tellraw @a [{text:"Gerekçe  ",color:"yellow"},{storage:"mugos:game",nbt:"result.reason",interpret:true,color:"white"}]
execute if data storage mugos:game result.leaders[0] run tellraw @a [{text:"Lider takımlar  ",color:"yellow"},{storage:"mugos:game",nbt:"result.leaders[]",interpret:true,separator:", ",color:"white"}]
function mugos:result/category {key:"mvp",obj:"mu_mvp",sign:1,div:1000000,kind:"int",label:"MVP",unit:"öldürme"}
function mugos:result/category {key:"kill",obj:"mu_kill",sign:1,div:1,kind:"int",label:"En fazla öldürme",unit:""}
function mugos:result/category {key:"far",obj:"mu_far",sign:1,div:1,kind:"tenth",label:"En uzak öldürme",unit:"blok"}
function mugos:result/category {key:"dealt",obj:"mu_dealt",sign:1,div:2,kind:"tenth",label:"En fazla hasar verme",unit:"kalp"}
function mugos:result/category {key:"got",obj:"mu_got",sign:-1,div:2,kind:"tenth",label:"En az hasar alma",unit:"kalp"}
function mugos:result/category {key:"heal",obj:"mu_heal",sign:1,div:20,kind:"tenth",label:"En fazla can yenileme",unit:"kalp"}
function mugos:result/category {key:"dia",obj:"mu_dia",sign:1,div:1,kind:"int",label:"En fazla elmas cevheri",unit:""}
function mugos:result/category {key:"gap",obj:"mu_gap",sign:1,div:1,kind:"int",label:"En fazla altın elma",unit:""}
function mugos:result/category {key:"life",obj:"mu_life",sign:1,div:1,kind:"time",label:"En uzun hayatta kalma",unit:""}
execute if data storage mugos:game firsts[0] run tellraw @a [{text:"İlk ölüm  ",color:"gray"},{storage:"mugos:game",nbt:"firsts[]",interpret:true,separator:", "}]
execute store result storage mugos:game result.win int 1 run scoreboard players get #win mu
execute store result storage mugos:game result.round int 1 run scoreboard players get #round mu
execute store result storage mugos:game result.sec int 1 run scoreboard players get #sec mu
data modify storage mugos:game history append from storage mugos:game result
