data modify storage mugos:game cat.id set from storage mugos:game queue[0].id
execute if data storage mugos:game cat{obj:"mu_mvp"} run function mugos:result/mvp with storage mugos:game cat
function mugos:result/compare with storage mugos:game cat
data remove storage mugos:game queue[0]
execute if data storage mugos:game queue[0] run function mugos:result/cat_next
