# Every menu click is a /trigger; its reply would fill the chat.
execute if score #feedback mu matches 0 run gamerule send_command_feedback false
execute if score #feedback mu matches 1 run gamerule send_command_feedback true
