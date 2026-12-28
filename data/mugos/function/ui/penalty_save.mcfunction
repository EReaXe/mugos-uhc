$execute unless score @s mu_val matches $(min)..$(max) run return 0
$scoreboard players operation #$(name) mu = @s mu_val
function mugos:ui/penalties
