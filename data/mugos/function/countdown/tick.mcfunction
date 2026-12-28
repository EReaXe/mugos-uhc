execute unless score #armed mu matches 1 run return run function mugos:countdown/cancel
execute unless score #ready mu matches 1 run return run function mugos:countdown/cancel
execute unless score #lobby mu matches 1 run return run function mugos:countdown/cancel
execute store result score #present mu if entity @a[tag=mu_play,tag=mu_counted]
execute unless score #present mu = #needed mu run return run function mugos:countdown/cancel
execute if entity @a[tag=mu_play,tag=!mu_counted] run return run function mugos:countdown/cancel
execute if score #console mu matches 0 run function mugos:countdown/host
execute if score #countdown mu matches 0 run return 0
scoreboard players remove #countdown mu 1
execute if score #countdown mu matches 0 run return run function mugos:countdown/go
execute if score #countdown mu matches 20 run function mugos:countdown/show
execute if score #countdown mu matches 40 run function mugos:countdown/show
execute if score #countdown mu matches 60 run function mugos:countdown/show
execute if score #countdown mu matches 80 run function mugos:countdown/show
execute if score #countdown mu matches 100 run function mugos:countdown/show
execute if score #countdown mu matches 120 run function mugos:countdown/show
execute if score #countdown mu matches 140 run function mugos:countdown/show
execute if score #countdown mu matches 160 run function mugos:countdown/show
execute if score #countdown mu matches 180 run function mugos:countdown/show
