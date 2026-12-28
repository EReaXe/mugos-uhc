$execute if score $(player) mu_death matches 1.. run return run function mugos:npc/died with storage mugos:game queue[0]
$execute unless data storage mugos:npc s.p$(id).Pos run return 0
$scoreboard players set #$(id) mu_npc 1
$scoreboard players set #$(id) mu_away 0
function mugos:messages/left
$data modify storage mugos:npc body set from storage mugos:npc s.p$(id)
$data modify storage mugos:npc body.id set value $(id)
$data modify storage mugos:npc body.team set value $(team)
$data modify storage mugos:npc body.player set value "$(player)"
data modify storage mugos:npc body.x set from storage mugos:npc body.Pos[0]
data modify storage mugos:npc body.y set from storage mugos:npc body.Pos[1]
data modify storage mugos:npc body.z set from storage mugos:npc body.Pos[2]
function mugos:npc/place with storage mugos:npc body
