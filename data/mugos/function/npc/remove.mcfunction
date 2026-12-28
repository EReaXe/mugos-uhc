function mugos:npc/unload
data modify entity @s equipment set value {}
team leave @s
tag @s remove mu_npc
tp @s ~ -2000 ~
kill @s
