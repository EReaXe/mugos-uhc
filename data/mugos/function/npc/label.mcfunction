$scoreboard players operation #$(id) mu_real = @s mu_cap
$data modify storage mugos:npc label.player set from storage mugos:game roster[{id:$(id)}].player
function mugos:npc/name with storage mugos:npc label
