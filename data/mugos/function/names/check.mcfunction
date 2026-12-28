data modify storage mugos:names letter set string storage mugos:names scan 0 1
execute if data storage mugos:names {letter:'"'} run scoreboard players set #valid mu 0
execute if data storage mugos:names {letter:"\\"} run scoreboard players set #valid mu 0
execute unless data storage mugos:names {letter:" "} run scoreboard players set #visible mu 1
scoreboard players remove #len mu 1
execute if score #len mu matches 1.. run data modify storage mugos:names scan set string storage mugos:names scan 1
execute if score #len mu matches 1.. run function mugos:names/check
