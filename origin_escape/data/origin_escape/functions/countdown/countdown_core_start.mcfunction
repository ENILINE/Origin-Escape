scoreboard players remove countdown countdown 1
execute store result bossbar countdown value run scoreboard players get countdown countdown
bossbar set countdown name [{"text":"第 "},{"score":{"name":"round","objective":"round"}},{"text":" 局，距离下次结算： "},{"score":{"name":"countdown","objective":"countdown"}},{"text":" 秒"}]
execute unless score countdown countdown matches 0 run schedule function origin_escape:countdown/countdown_core_start 1s
execute if score countdown countdown matches 0 run function origin_escape:decide/decide_core
execute if score countdown countdown matches 30 run function origin_escape:countdown/title_display
execute if score countdown countdown matches 2 run function origin_escape:countdown/play_exp_sound_1
scoreboard players get countdown countdown