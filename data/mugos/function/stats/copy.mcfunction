$scoreboard players operation #$(id) mu_kill = @s mu_kill
$scoreboard players operation #$(id) mu_dealt = @s mu_dealt
$scoreboard players operation #$(id) mu_got = @s mu_got
$scoreboard players operation #$(id) mu_heal = @s mu_heal
$scoreboard players operation #$(id) mu_dia = @s mu_dia
$scoreboard players operation #$(id) mu_gap = @s mu_gap
$scoreboard players operation #$(id) mu_far = @s mu_far
$execute if entity @s[tag=mu_alive] run scoreboard players operation #$(id) mu_real = @s mu_real
