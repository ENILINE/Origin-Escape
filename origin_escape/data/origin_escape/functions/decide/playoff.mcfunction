title @a title "出现并列第一，加赛一局"
execute if score red overall_max_dist matches 1 run tellraw @a [{"text":"当前最远距离:红队，加10分参与计算，计算后扣除","color":"red"}]
execute if score yellow overall_max_dist matches 1 run tellraw @a [{"text":"当前最远距离:黄队，加10分参与计算，计算后扣除","color":"yellow"}]
execute if score green overall_max_dist matches 1 run tellraw @a [{"text":"当前最远距离:绿队，加10分参与计算，计算后扣除","color":"green"}]
execute if score blue overall_max_dist matches 1 run tellraw @a [{"text":"当前最远距离:蓝队，加10分参与计算，计算后扣除","color":"blue"}]

execute if score red overall_max_dist matches 1 run scoreboard players remove red escape_score 10
execute if score yellow overall_max_dist matches 1 run scoreboard players remove yellow escape_score 10
execute if score green overall_max_dist matches 1 run scoreboard players remove green escape_score 10
execute if score blue overall_max_dist matches 1 run scoreboard players remove blue escape_score 10

scoreboard players set red overall_max_dist 0
scoreboard players set yellow overall_max_dist 0
scoreboard players set green overall_max_dist 0
scoreboard players set blue overall_max_dist 0

function origin_escape:countdown/countdown_core_start
