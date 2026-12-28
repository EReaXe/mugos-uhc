scoreboard players set #best mu -1
$execute if score #c1 mu matches 1 run scoreboard players operation #best mu > #$(key)1 mu
$execute if score #c2 mu matches 1 run scoreboard players operation #best mu > #$(key)2 mu
$execute if score #c3 mu matches 1 run scoreboard players operation #best mu > #$(key)3 mu
$execute if score #c4 mu matches 1 run scoreboard players operation #best mu > #$(key)4 mu
$execute if score #c5 mu matches 1 run scoreboard players operation #best mu > #$(key)5 mu
$execute if score #c6 mu matches 1 run scoreboard players operation #best mu > #$(key)6 mu
$execute if score #c7 mu matches 1 run scoreboard players operation #best mu > #$(key)7 mu
$execute if score #c8 mu matches 1 run scoreboard players operation #best mu > #$(key)8 mu
$execute if score #c9 mu matches 1 run scoreboard players operation #best mu > #$(key)9 mu
$execute if score #c10 mu matches 1 run scoreboard players operation #best mu > #$(key)10 mu
$execute if score #c11 mu matches 1 run scoreboard players operation #best mu > #$(key)11 mu
$execute if score #c12 mu matches 1 run scoreboard players operation #best mu > #$(key)12 mu
$execute if score #c1 mu matches 1 if score #$(key)1 mu < #best mu run scoreboard players set #c1 mu 0
$execute if score #c2 mu matches 1 if score #$(key)2 mu < #best mu run scoreboard players set #c2 mu 0
$execute if score #c3 mu matches 1 if score #$(key)3 mu < #best mu run scoreboard players set #c3 mu 0
$execute if score #c4 mu matches 1 if score #$(key)4 mu < #best mu run scoreboard players set #c4 mu 0
$execute if score #c5 mu matches 1 if score #$(key)5 mu < #best mu run scoreboard players set #c5 mu 0
$execute if score #c6 mu matches 1 if score #$(key)6 mu < #best mu run scoreboard players set #c6 mu 0
$execute if score #c7 mu matches 1 if score #$(key)7 mu < #best mu run scoreboard players set #c7 mu 0
$execute if score #c8 mu matches 1 if score #$(key)8 mu < #best mu run scoreboard players set #c8 mu 0
$execute if score #c9 mu matches 1 if score #$(key)9 mu < #best mu run scoreboard players set #c9 mu 0
$execute if score #c10 mu matches 1 if score #$(key)10 mu < #best mu run scoreboard players set #c10 mu 0
$execute if score #c11 mu matches 1 if score #$(key)11 mu < #best mu run scoreboard players set #c11 mu 0
$execute if score #c12 mu matches 1 if score #$(key)12 mu < #best mu run scoreboard players set #c12 mu 0
function mugos:result/count
