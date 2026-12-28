execute unless data storage mugos:game roster[0] run return 0
# Bütün yaşayanlar çevrimiçiyken manken süresi işlemez.
execute store result score #onlineAlive mu if entity @a[tag=mu_alive]
execute if score #onlineAlive mu = #souls mu if score #onlineAlive mu = #seen mu run return 0
data modify storage mugos:game queue set from storage mugos:game roster
function mugos:grace/next with storage mugos:game queue[0]
execute store result score #seen mu if entity @a[tag=mu_alive]
