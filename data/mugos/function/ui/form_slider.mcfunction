data modify storage mugos:ui form.field set value "$(v)"
data modify storage mugos:ui form.err set value ""
execute if score #bad mu matches 1 run function mugos:ui/form_error with storage mugos:ui form
function mugos:ui/form_slider_show with storage mugos:ui form
