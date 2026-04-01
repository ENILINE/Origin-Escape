execute if score red last_distance >= yellow last_distance if score red last_distance >= green last_distance if score red last_distance >= blue last_distance run scoreboard players set red overall_max_dist 1
execute if score yellow last_distance >= red last_distance if score yellow last_distance >= green last_distance if score yellow last_distance >= blue last_distance run scoreboard players set yellow overall_max_dist 1
execute if score green last_distance >= red last_distance if score green last_distance >= yellow last_distance if score green last_distance >= blue last_distance run scoreboard players set green overall_max_dist 1
execute if score blue last_distance >= red last_distance if score blue last_distance >= yellow last_distance if score blue last_distance >= green last_distance run scoreboard players set blue overall_max_dist 1

execute if score red overall_max_dist matches 1 run scoreboard players add red escape_score 10
execute if score yellow overall_max_dist matches 1 run scoreboard players add yellow escape_score 10
execute if score green overall_max_dist matches 1 run scoreboard players add green escape_score 10
execute if score blue overall_max_dist matches 1 run scoreboard players add blue escape_score 10

#这个function后面的部分AI率100%
#AI太好用了你们知道吗

# 重置临时变量
scoreboard players set #max temp_max_1 -2147483648
scoreboard players set #count temp_count 0

# 查找最高分数
execute store result score #max temp_max_1 run scoreboard players operation #max temp_max_1 > red escape_score
execute store result score #max temp_max_1 run scoreboard players operation #max temp_max_1 > yellow escape_score
execute store result score #max temp_max_1 run scoreboard players operation #max temp_max_1 > green escape_score
execute store result score #max temp_max_1 run scoreboard players operation #max temp_max_1 > blue escape_score

# 统计达到最高分数的玩家数量
execute if score red escape_score = #max temp_max_1 run scoreboard players add #count temp_count 1
execute if score yellow escape_score = #max temp_max_1 run scoreboard players add #count temp_count 1
execute if score green escape_score = #max temp_max_1 run scoreboard players add #count temp_count 1
execute if score blue escape_score = #max temp_max_1 run scoreboard players add #count temp_count 1

# 检查结果并处理
execute if score #count temp_count matches 1 run function origin_escape:decide/end_game
execute if score #count temp_count matches 2.. run function origin_escape:decide/playoff