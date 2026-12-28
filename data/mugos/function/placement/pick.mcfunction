data modify storage mugos:gen pool set from storage mugos:gen sites
scoreboard players operation #maxIndex mu = #sites mu
scoreboard players remove #maxIndex mu 1
execute if score #teams mu matches 1.. run function mugos:placement/choose {team:1}
execute if score #teams mu matches 2.. run function mugos:placement/choose {team:2}
execute if score #teams mu matches 3.. run function mugos:placement/choose {team:3}
execute if score #teams mu matches 4.. run function mugos:placement/choose {team:4}
execute if score #teams mu matches 5.. run function mugos:placement/choose {team:5}
execute if score #teams mu matches 6.. run function mugos:placement/choose {team:6}
execute if score #teams mu matches 7.. run function mugos:placement/choose {team:7}
execute if score #teams mu matches 8.. run function mugos:placement/choose {team:8}
execute if score #teams mu matches 9.. run function mugos:placement/choose {team:9}
execute if score #teams mu matches 10.. run function mugos:placement/choose {team:10}
execute if score #teams mu matches 11.. run function mugos:placement/choose {team:11}
execute if score #teams mu matches 12.. run function mugos:placement/choose {team:12}
