scoreboard players set #million mu 1000000
$scoreboard players operation #$(id) mu_mvp = #$(id) mu_kill
$scoreboard players operation #$(id) mu_mvp *= #million mu
$scoreboard players operation #$(id) mu_mvp += #$(id) mu_dealt
