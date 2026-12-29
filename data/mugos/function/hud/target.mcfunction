tag @s add mu_self
execute if entity @s[team=mu1] run tag @a[team=mu1,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu2] run tag @a[team=mu2,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu3] run tag @a[team=mu3,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu4] run tag @a[team=mu4,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu5] run tag @a[team=mu5,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu6] run tag @a[team=mu6,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu7] run tag @a[team=mu7,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu8] run tag @a[team=mu8,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu9] run tag @a[team=mu9,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu10] run tag @a[team=mu10,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu11] run tag @a[team=mu11,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
execute if entity @s[team=mu12] run tag @a[team=mu12,tag=mu_alive,tag=!mu_self,distance=0..,sort=nearest,limit=1] add mu_pointer
tag @s remove mu_self
execute unless entity @a[tag=mu_pointer] run return 0
data modify storage mugos:hud bar.heart set value " ❤"
execute if entity @a[tag=mu_pointer,scores={mu_hp=7..14}] run data modify storage mugos:hud bar.mcHealth set value "yellow"
execute if entity @a[tag=mu_pointer,scores={mu_hp=..6}] run data modify storage mugos:hud bar.mcHealth set value "red"
execute store result score #look mu run data get entity @s Rotation[0]
execute summon minecraft:marker run function mugos:hud/bearing
scoreboard players operation #angle mu -= #look mu
scoreboard players add #angle mu 22
scoreboard players operation #angle mu %= #turn mu
scoreboard players operation #angle mu /= #sector mu
execute if score #angle mu matches 0 run data modify storage mugos:hud bar.arrow set value "  ↑ "
execute if score #angle mu matches 1 run data modify storage mugos:hud bar.arrow set value "  ↗ "
execute if score #angle mu matches 2 run data modify storage mugos:hud bar.arrow set value "  → "
execute if score #angle mu matches 3 run data modify storage mugos:hud bar.arrow set value "  ↘ "
execute if score #angle mu matches 4 run data modify storage mugos:hud bar.arrow set value "  ↓ "
execute if score #angle mu matches 5 run data modify storage mugos:hud bar.arrow set value "  ↙ "
execute if score #angle mu matches 6 run data modify storage mugos:hud bar.arrow set value "  ← "
execute if score #angle mu matches 7 run data modify storage mugos:hud bar.arrow set value "  ↖ "
execute if entity @a[tag=mu_pointer,distance=..1.5] run data modify storage mugos:hud bar.arrow set value "  ◆ "
