execute store result storage mugos:ui view.teams int 1 run scoreboard players get #teams mu
execute store result storage mugos:ui view.players int 1 run scoreboard players get #players mu
execute store result storage mugos:ui view.pvp int 1 run scoreboard players get #pvp mu
execute store result storage mugos:ui view.delay int 1 run scoreboard players get #delay mu
execute store result storage mugos:ui view.meetup int 1 run scoreboard players get #meetup mu
execute store result storage mugos:ui view.limit int 1 run scoreboard players get #limit mu
execute store result storage mugos:ui view.width int 1 run scoreboard players get #width mu
execute store result storage mugos:ui view.final int 1 run scoreboard players get #final mu
execute store result storage mugos:ui view.shield int 1 run scoreboard players get #shield mu
function mugos:ui/flag {k:"nether",s:"nether"}
function mugos:ui/ban {k:"banApple"}
function mugos:ui/ban {k:"banTotem"}
function mugos:ui/ban {k:"banPotion"}
function mugos:ui/ban {k:"banStew"}
function mugos:ui/ban {k:"banTrade"}
function mugos:ui/ban {k:"banMace"}
function mugos:player/config_show with storage mugos:ui view
