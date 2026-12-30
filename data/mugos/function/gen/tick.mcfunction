execute unless score #ggap mu = #gap mu run return run function mugos:gen/cancel
execute unless score #gmargin mu = #margin mu run return run function mugos:gen/cancel
execute unless score #gw mu = #width mu run return run function mugos:gen/cancel
execute unless score #gx mu = #x mu run return run function mugos:gen/cancel
execute unless score #gz mu = #z mu run return run function mugos:gen/cancel
execute unless data storage mugos:gen queue[0] run function mugos:gen/batch
scoreboard players add #wait mu 1
execute if score #wait mu matches 2400.. run return run function mugos:gen/timeout
execute if data storage mugos:gen queue[0] run function mugos:gen/check with storage mugos:gen queue[0]
execute if score #done mu = #total mu run function mugos:gen/finish
