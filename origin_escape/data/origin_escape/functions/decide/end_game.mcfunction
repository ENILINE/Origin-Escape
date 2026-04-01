schedule clear origin_escape:countdown/countdown_core_start
effect give @a resistance 1000000 5 true
effect give @a saturation 1000000 0 true
gamemode adventure @a[team=!,team=!white]
scoreboard players set bool_started bool_started 2
scoreboard players enable @a end_game_options
function origin_escape:decide/end_game_options

execute if score red overall_max_dist matches 1 run tellraw @a [{"text":"游戏结束时最远距离:红队，加10分","color":"red"}]
execute if score yellow overall_max_dist matches 1 run tellraw @a [{"text":"游戏结束时最远距离:黄队，加10分","color":"yellow"}]
execute if score green overall_max_dist matches 1 run tellraw @a [{"text":"游戏结束时最远距离:绿队，加10分","color":"green"}]
execute if score blue overall_max_dist matches 1 run tellraw @a [{"text":"游戏结束时最远距离:蓝队，加10分","color":"blue"}]

execute if score red escape_score = #max temp_max_1 run title @a title [{"text":"游戏结束","color":"red"}]
execute if score red escape_score = #max temp_max_1 run title @a subtitle [{"text":"红队获胜！","color":"red"}]
execute if score yellow escape_score = #max temp_max_1 run title @a title [{"text":"游戏结束","color":"yellow"}]
execute if score yellow escape_score = #max temp_max_1 run title @a subtitle [{"text":"黄队获胜！","color":"yellow"}]
execute if score green escape_score = #max temp_max_1 run title @a title [{"text":"游戏结束","color":"green"}]
execute if score green escape_score = #max temp_max_1 run title @a subtitle [{"text":"绿队获胜！","color":"green"}]
execute if score blue escape_score = #max temp_max_1 run title @a title [{"text":"游戏结束","color":"blue"}]
execute if score blue escape_score = #max temp_max_1 run title @a subtitle [{"text":"蓝队获胜！","color":"blue"}]

execute as @a at @s run playsound ui.toast.challenge_complete master @s ~ ~ ~ 1 1

tellraw @a {"text": "点击发送gg","color": "red","underlined": true,"clickEvent": {"action": "run_command", "value": "gg"}}
tellraw @a {"text": "点击传送回原点大厅","color": "yellow","underlined": true,"clickEvent": {"action": "run_command", "value": "/trigger end_game_options set 2"}}
tellraw @a {"text": "点击切换旁观者模式","color": "green","underlined": true,"clickEvent": {"action": "run_command", "value": "/trigger end_game_options set 3"}}
tellraw @a {"text": "点击切换冒险模式","color": "blue","underlined": true,"clickEvent": {"action": "run_command", "value": "/trigger end_game_options set 4"}}
