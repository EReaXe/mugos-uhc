execute unless entity @s[tag=mu_admin] run return run function mugos:player/claim_page
function mugos:config/scale
execute if score #active mu matches 1 run return run function mugos:live
function mugos:ui/checks
function mugos:ui/admin with storage mugos:ui view
