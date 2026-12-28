# Run by the button of player/claim_page with the rights of the player: the game itself refuses it to everyone without command permission.
execute unless entity @s[type=minecraft:player] run return 0
tag @s add mu_admin
function mugos:admin
