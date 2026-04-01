execute if score bool_started bool_started matches 0 run team join green @s
execute if score bool_started bool_started matches 0 run tellraw @a [ { "selector": "@s", "color": "green" }, { "text": "已加入", "color": "white" }, { "text": "绿队", "color": "green" } ]
advancement revoke @s only origin_escape:join_yellow
advancement revoke @s only origin_escape:join_blue
advancement revoke @s only origin_escape:join_red
scoreboard players set @s team_members 3