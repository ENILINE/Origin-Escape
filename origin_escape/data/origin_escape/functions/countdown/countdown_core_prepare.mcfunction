scoreboard players remove countdown countdown 1
execute store result bossbar countdown value run scoreboard players get countdown countdown
bossbar set minecraft:countdown name {"text":"出发倒计时: ","extra":[{"score":{"name":"countdown","objective":"countdown"}}]}
execute unless score countdown countdown matches 0 run schedule function origin_escape:countdown/countdown_core_prepare 1s
execute if score countdown countdown matches 0 run function origin_escape:core/start_game
execute if score countdown countdown matches 2 run function origin_escape:countdown/play_exp_sound_1