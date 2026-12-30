# Genişlik aralıklarında doğrusal geçiş. 100 blokta 12 takım için de yer bırak.
execute if score #width mu matches ..300 run function mugos:config/interpolate {base:100,span:200,g:12,dg:38,m:5,dm:15}
execute if score #width mu matches 301..500 run function mugos:config/interpolate {base:300,span:200,g:50,dg:30,m:20,dm:10}
execute if score #width mu matches 501..1000 run function mugos:config/interpolate {base:500,span:500,g:80,dg:70,m:30,dm:20}
execute if score #width mu matches 1001..2000 run function mugos:config/interpolate {base:1000,span:1000,g:150,dg:200,m:50,dm:50}
execute if score #width mu matches 2001..3000 run function mugos:config/interpolate {base:2000,span:1000,g:350,dg:150,m:100,dm:50}
execute if score #width mu matches 3001..4000 run function mugos:config/interpolate {base:3000,span:1000,g:500,dg:200,m:150,dm:50}
execute if score #width mu matches 4001.. run function mugos:config/interpolate {base:4000,span:4000,g:700,dg:700,m:200,dm:200}
execute unless score #manualGap mu matches 1 run scoreboard players operation #gap mu = #suggestGap mu
execute unless score #manualMargin mu matches 1 run scoreboard players operation #margin mu = #suggestMargin mu
function mugos:gen/validate
