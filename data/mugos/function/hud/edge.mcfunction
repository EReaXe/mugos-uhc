execute store result score #hud_px mu run data get storage mugos:hud pos[0] 10
execute store result score #hud_pz mu run data get storage mugos:hud pos[2] 10
execute if score #hud_px mu > #hud_minx mu if score #hud_px mu < #hud_maxx mu if score #hud_pz mu > #hud_minz mu if score #hud_pz mu < #hud_maxz mu run return 0
data modify storage mugos:hud bar.mcArea set value "red"
data modify storage mugos:hud bar.mcWidth set value "red"
