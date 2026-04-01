execute if score bool_started bool_started matches 0 run team join blue @s
execute if score bool_started bool_started matches 0 run tellraw @a [ { "selector": "@s", "color": "blue" }, { "text": "已加入", "color": "white" }, { "text": "蓝队", "color": "blue" } ]
advancement revoke @s only origin_escape:join_yellow
advancement revoke @s only origin_escape:join_green
advancement revoke @s only origin_escape:join_red
scoreboard players set @s team_members 4