execute unless data storage mugos:game roster[0] run return 0
data modify storage mugos:game queue set from storage mugos:game roster
function mugos:grace/next with storage mugos:game queue[0]
execute store result score #seen mu if entity @a[tag=mu_alive]
