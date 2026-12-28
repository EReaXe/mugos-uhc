$data modify storage mugos:ui view.list append value {label:{text:"$(state)"},width:148,action:{type:"minecraft:run_command",command:"/trigger mu_pick set $(id)"}}
data modify storage mugos:ui view.list[-1].label.extra set from storage mugos:ui view.name.extra
