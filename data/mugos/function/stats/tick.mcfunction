execute unless score @s mu_taken = @s mu_tlast run function mugos:stats/taken
execute unless score @s mu_hp = @s mu_hplast run scoreboard players set @s mu_dirty 1
execute unless score @s mu_hp = @s mu_hplast run scoreboard players operation @s mu_hplast = @s mu_hp
