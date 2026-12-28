$execute if score #sec mu < #limitSec mu run bossbar set mugos:next name {text:"$(secmz)$(secm):$(secsz)$(secs)   •   $(event)  $(nextmz)$(nextm):$(nextsz)$(nexts)",color:"yellow"}
$execute if score #sec mu >= #limitSec mu run bossbar set mugos:next name {text:"$(secmz)$(secm):$(secsz)$(secs)   •   Final   •   Son takım kazanır",color:"gold"}
