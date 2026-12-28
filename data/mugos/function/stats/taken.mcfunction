scoreboard players operation #d mu = @s mu_taken
scoreboard players operation #d mu -= @s mu_tlast
scoreboard players operation @s mu_tlast = @s mu_taken
execute if score #d mu matches 1.. run scoreboard players operation @s mu_got += #d mu
