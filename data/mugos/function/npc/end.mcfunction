$tellraw @a [{storage:"mugos:game",nbt:"roster[{id:$(id)}].name",interpret:true,color:"red"},{text:" bağlantısı yokken elendi."}]
$scoreboard players operation #$(id) mu_got += @s mu_got
$data modify storage mugos:npc loot set from storage mugos:npc s.p$(id)
data modify storage mugos:npc loot.equipment set from entity @s equipment
$data remove storage mugos:npc s.p$(id)
function mugos:npc/loot
$function mugos:tournament/fall {id:$(id),team:$(team)}
function mugos:npc/remove
