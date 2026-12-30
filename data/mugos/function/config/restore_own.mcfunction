# The removed practice mode kept the own settings in #own_*. Runs once in a world where it was left on.
scoreboard players operation #teams mu = #own_teams mu
scoreboard players operation #players mu = #own_players mu
scoreboard players operation #auto mu = #own_auto mu
scoreboard players operation #limit mu = #own_limit mu
scoreboard players operation #pvp mu = #own_pvp mu
scoreboard players operation #delay mu = #own_delay mu
scoreboard players operation #meetup mu = #own_meetup mu
scoreboard players operation #duration mu = #own_duration mu
scoreboard players operation #width mu = #own_width mu
scoreboard players reset #own_teams mu
scoreboard players reset #own_players mu
scoreboard players reset #own_auto mu
scoreboard players reset #own_limit mu
scoreboard players reset #own_pvp mu
scoreboard players reset #own_delay mu
scoreboard players reset #own_meetup mu
scoreboard players reset #own_duration mu
scoreboard players reset #own_width mu
scoreboard players reset #practice mu
data remove storage mugos:practice site
function mugos:config/derive
function mugos:config/spacing
