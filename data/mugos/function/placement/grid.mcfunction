$scoreboard players add #pad mu $(offset)
scoreboard players operation #pitch mu = #pad mu
scoreboard players operation #pitch mu *= #two mu
$scoreboard players add #pitch mu $(window)
scoreboard players operation #grid mu = #width mu
scoreboard players operation #grid mu /= #pitch mu
scoreboard players operation #grid mu < #eight mu
scoreboard players operation #capacity mu = #grid mu
scoreboard players operation #capacity mu *= #grid mu
