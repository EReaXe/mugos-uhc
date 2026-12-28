scoreboard players set #deaths mu 0
scoreboard players set #changed mu 0
scoreboard players set #firstClock mu -1
scoreboard players set #beat mu 0
execute as @a[tag=mu_alive] run function mugos:npc/phase
scoreboard players set #beat mu 0
scoreboard players set @a[tag=mu_alive] mu_kill 0
scoreboard players set @a[tag=mu_alive] mu_dealt 0
scoreboard players set @a[tag=mu_alive] mu_got 0
scoreboard players set @a[tag=mu_alive] mu_heal 0
scoreboard players set @a[tag=mu_alive] mu_dia1 0
scoreboard players set @a[tag=mu_alive] mu_dia2 0
scoreboard players set @a[tag=mu_alive] mu_dia 0
scoreboard players set @a[tag=mu_alive] mu_gap 0
scoreboard players set @a[tag=mu_alive] mu_far 0
scoreboard players set @a[tag=mu_alive] mu_debt 0
scoreboard players set @a[tag=mu_alive] mu_taken 0
scoreboard players set @a[tag=mu_alive] mu_tlast 0
scoreboard players set @a[tag=mu_alive] mu_real 2000
scoreboard players set @a[tag=mu_alive] mu_abs 0
scoreboard players set @a[tag=mu_alive] mu_dirty 1
advancement revoke @a only mugos:inventory
advancement revoke @a only mugos:killed
advancement revoke @a only mugos:hurt
advancement revoke @a only mugos:hit_npc
execute as @a run scoreboard players display numberformat @s mu_hp
