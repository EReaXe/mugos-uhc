execute as @a[tag=!mu_inside] run ride @s dismount
execute as @a[tag=!mu_inside] unless entity @s[tag=mu_admin,gamemode=creative] run gamemode adventure @s
effect give @a[tag=!mu_inside] minecraft:resistance 3 4 true
$execute positioned $(x) 301 $(z) run tp @a[tag=!mu_inside] ~0.5 ~ ~0.5
tag @a add mu_inside
