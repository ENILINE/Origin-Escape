#这个function AI率100%
#AI太好用了你们知道吗
#进入地狱或末地不影响计算，但从玩家的角度来说，在地狱跑图，结算前回主世界肯定是最佳选择

# 获取当前实体的X坐标并存储到temp_x
execute store result score @s temp_x run data get entity @s Pos[0] 1

# 获取当前实体的Z坐标并存储到temp_z
execute store result score @s temp_z run data get entity @s Pos[2] 1

# 计算 |X| 并存入 temp_abs
execute if score @s temp_x matches ..-1 run scoreboard players operation @s temp_abs = #zero const
execute if score @s temp_x matches ..-1 run scoreboard players operation @s temp_abs -= @s temp_x
execute if score @s temp_x matches 0.. run scoreboard players operation @s temp_abs = @s temp_x

# 将 |X| 作为初始最大值
scoreboard players operation @s temp_max = @s temp_abs

# 计算 |Z| 并存入 temp_abs
execute if score @s temp_z matches ..-1 run scoreboard players operation @s temp_abs = #zero const
execute if score @s temp_z matches ..-1 run scoreboard players operation @s temp_abs -= @s temp_z
execute if score @s temp_z matches 0.. run scoreboard players operation @s temp_abs = @s temp_z

# 比较 |Z| 与当前最大值，取较大者
execute if score @s temp_abs > @s temp_max run scoreboard players operation @s temp_max = @s temp_abs

# 根据队伍更新last_distance
execute if entity @s[team=red] run execute if score @s temp_max > red last_distance run scoreboard players operation red last_distance = @s temp_max
execute if entity @s[team=yellow] run execute if score @s temp_max > yellow last_distance run scoreboard players operation yellow last_distance = @s temp_max
execute if entity @s[team=green] run execute if score @s temp_max > green last_distance run scoreboard players operation green last_distance = @s temp_max
execute if entity @s[team=blue] run execute if score @s temp_max > blue last_distance run scoreboard players operation blue last_distance = @s temp_max