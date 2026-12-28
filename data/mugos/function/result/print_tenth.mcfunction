$tellraw @a [{text:"$(label)  ",color:"gray"},{storage:"mugos:game",nbt:"names[]",interpret:true,separator:", "},{text:"  $(a),$(b) $(unit)",color:"aqua"}]
$data modify storage mugos:game result.stats.$(key) set value {value:"$(a),$(b) $(unit)"}
$data modify storage mugos:game result.stats.$(key).names set from storage mugos:game names
