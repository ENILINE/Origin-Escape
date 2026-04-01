execute if score bool_started bool_started matches 0 run team join red @s
execute if score bool_started bool_started matches 0 run tellraw @a [ { "selector": "@s", "color": "red" }, { "text": "已加入", "color": "white" }, { "text": "红队", "color": "red" } ]
advancement revoke @s only origin_escape:join_yellow
advancement revoke @s only origin_escape:join_green
advancement revoke @s only origin_escape:join_blue
scoreboard players set @s team_members 1