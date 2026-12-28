scoreboard players set #changed mu 0
scoreboard players set #left mu 0
scoreboard players set #souls mu 0
execute if score #mu1 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu1 mu matches 1.. run scoreboard players operation #souls mu += #mu1 mu
execute if score #mu2 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu2 mu matches 1.. run scoreboard players operation #souls mu += #mu2 mu
execute if score #mu3 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu3 mu matches 1.. run scoreboard players operation #souls mu += #mu3 mu
execute if score #mu4 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu4 mu matches 1.. run scoreboard players operation #souls mu += #mu4 mu
execute if score #mu5 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu5 mu matches 1.. run scoreboard players operation #souls mu += #mu5 mu
execute if score #mu6 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu6 mu matches 1.. run scoreboard players operation #souls mu += #mu6 mu
execute if score #mu7 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu7 mu matches 1.. run scoreboard players operation #souls mu += #mu7 mu
execute if score #mu8 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu8 mu matches 1.. run scoreboard players operation #souls mu += #mu8 mu
execute if score #mu9 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu9 mu matches 1.. run scoreboard players operation #souls mu += #mu9 mu
execute if score #mu10 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu10 mu matches 1.. run scoreboard players operation #souls mu += #mu10 mu
execute if score #mu11 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu11 mu matches 1.. run scoreboard players operation #souls mu += #mu11 mu
execute if score #mu12 mu matches 1.. run scoreboard players add #left mu 1
execute if score #mu12 mu matches 1.. run scoreboard players operation #souls mu += #mu12 mu
execute if score #left mu matches 3 if score #oldLeft mu matches 4.. run function mugos:messages/last_three
scoreboard players operation #oldLeft mu = #left mu
execute if score #left mu matches ..1 run function mugos:finish
