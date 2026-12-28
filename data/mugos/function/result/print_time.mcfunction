$tellraw @a [{text:"$(label)  ",color:"gray"},{storage:"mugos:game",nbt:"names[]",interpret:true,separator:", "},{text:"  $(a):$(z)$(b)",color:"aqua"}]
$data modify storage mugos:game result.stats.$(key) set value {value:"$(a):$(z)$(b)"}
$data modify storage mugos:game result.stats.$(key).names set from storage mugos:game names
