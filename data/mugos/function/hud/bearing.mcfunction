tp @s ~ ~ ~ facing entity @a[tag=mu_pointer,limit=1] feet
execute store result score #angle mu run data get entity @s Rotation[0]
kill @s
