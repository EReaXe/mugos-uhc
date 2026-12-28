data merge entity @s {text:{selector:"@a[tag=mu_ui_name,limit=1]"}}
data modify storage mugos:ui view.name set value {text:"",extra:[]}
data modify storage mugos:ui view.name.extra append from entity @s text
kill @s
