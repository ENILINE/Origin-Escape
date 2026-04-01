execute if score bool_started bool_started matches 0 run team join yellow @s
execute if score bool_started bool_started matches 0 run tellraw @a [ { "selector": "@s", "color": "yellow" }, { "text": "已加入", "color": "white" }, { "text": "黄队", "color": "yellow" } ]
advancement revoke @s only origin_escape:join_blue
advancement revoke @s only origin_escape:join_green
advancement revoke @s only origin_escape:join_red
scoreboard players set @s team_members 2