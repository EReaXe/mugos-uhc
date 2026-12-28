execute store result score #own mu run data get storage mugos:gen queue[0].owned
$execute if score #own mu matches 1 run forceload remove $(x) $(z)
data remove storage mugos:gen queue[0]
