scoreboard objectives remove escape_score
scoreboard objectives add escape_score dummy "逃逸分数"

scoreboard players set red escape_score 0
scoreboard players set yellow escape_score 0
scoreboard players set green escape_score 0
scoreboard players set blue escape_score 0

scoreboard objectives remove last_distance
scoreboard objectives add last_distance dummy
#means the max distance in the last round
scoreboard players set red last_distance 0
scoreboard players set yellow last_distance 0
scoreboard players set green last_distance 0
scoreboard players set blue last_distance 0

scoreboard objectives remove team_members
scoreboard objectives add team_members dummy "分队情况"
scoreboard objectives setdisplay sidebar team_members
scoreboard players add @a team_members 0

scoreboard objectives remove round
scoreboard objectives add round dummy

scoreboard objectives add temp_x dummy
scoreboard objectives add temp_z dummy
scoreboard objectives add temp_abs dummy
scoreboard objectives add temp_max dummy
scoreboard objectives add temp_max_1 dummy
scoreboard objectives add temp_count dummy

scoreboard objectives add const dummy
scoreboard players set #zero const 0
scoreboard players set #minus_one const -1

scoreboard objectives add end_game_options trigger
scoreboard players set @a end_game_options 0

scoreboard objectives add tp trigger
scoreboard players set @a tp 0

scoreboard objectives add bool_started dummy
scoreboard players set bool_started bool_started 0


scoreboard objectives add overall_max_dist dummy
#a bool which means the overall max distance owner
scoreboard players set red overall_max_dist 0
scoreboard players set yellow overall_max_dist 0
scoreboard players set green overall_max_dist 0
scoreboard players set blue overall_max_dist 0

scoreboard objectives add warm_up_unlocked dummy
scoreboard players add warm_up_unlocked warm_up_unlocked 0