scoreboard players operation #offsetW mu = #width mu
$scoreboard players remove #offsetW mu $(base)
$scoreboard players set #spanW mu $(span)
$scoreboard players set #suggestGap mu $(dg)
scoreboard players operation #suggestGap mu *= #offsetW mu
scoreboard players operation #suggestGap mu /= #spanW mu
$scoreboard players add #suggestGap mu $(g)
$scoreboard players set #suggestMargin mu $(dm)
scoreboard players operation #suggestMargin mu *= #offsetW mu
scoreboard players operation #suggestMargin mu /= #spanW mu
$scoreboard players add #suggestMargin mu $(m)
