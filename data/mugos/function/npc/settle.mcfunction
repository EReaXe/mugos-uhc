execute store result storage mugos:npc debt.amount double 0.01 run scoreboard players get @s mu_debt
function mugos:npc/pay with storage mugos:npc debt
execute if score #paid mu matches 1 run scoreboard players set @s mu_debt 0
