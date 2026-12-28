scoreboard players operation #d mu = @s mu_taken
scoreboard players operation #d mu -= @s mu_tlast
scoreboard players operation @s mu_tlast = @s mu_taken
execute if score #d mu matches 1.. run scoreboard players operation @s mu_got += #d mu
execute unless score @s mu_hp = @s mu_hplast run scoreboard players set @s mu_dirty 1
scoreboard players operation @s mu_hplast = @s mu_hp
