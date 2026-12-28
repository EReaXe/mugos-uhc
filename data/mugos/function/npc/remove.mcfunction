function mugos:npc/unload
data modify entity @s equipment set value {}
team leave @s
tp @s ~ -2000 ~
kill @s
