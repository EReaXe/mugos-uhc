# From the menu: when the start has to wait, show what it is waiting for.
function mugos:start
execute if score #shown mu matches 1 run return 0
execute if score #pending mu matches 1 run return run function mugos:ui/progress
execute if score #armed mu matches 1 run function mugos:ui/progress
