$execute positioned $(x) $(y) $(z) run tp @a[tag=mu_play,team=mu$(team)] ~ ~ ~
$execute if score #players mu matches 2.. positioned $(x) $(y) $(z) run tp @a[tag=mu_play,team=mu$(team),limit=1] ~1 ~ ~
