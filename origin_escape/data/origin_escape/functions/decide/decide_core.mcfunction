scoreboard players set red last_distance 0
scoreboard players set yellow last_distance 0
scoreboard players set green last_distance 0
scoreboard players set blue last_distance 0
execute as @a[team=red] run function origin_escape:decide/compute_max
execute as @a[team=yellow] run function origin_escape:decide/compute_max
execute as @a[team=green] run function origin_escape:decide/compute_max
execute as @a[team=blue] run function origin_escape:decide/compute_max

scoreboard players add red escape_score 1
scoreboard players add yellow escape_score 1
scoreboard players add blue escape_score 1
scoreboard players add green escape_score 1
execute if score red last_distance >= yellow last_distance run scoreboard players add red escape_score 1
execute if score red last_distance >= green last_distance run scoreboard players add red escape_score 1
execute if score red last_distance >= blue last_distance run scoreboard players add red escape_score 1
execute if score yellow last_distance >= red last_distance run scoreboard players add yellow escape_score 1
execute if score yellow last_distance >= green last_distance run scoreboard players add yellow escape_score 1
execute if score yellow last_distance >= blue last_distance run scoreboard players add yellow escape_score 1
execute if score green last_distance >= red last_distance run scoreboard players add green escape_score 1
execute if score green last_distance >= yellow last_distance run scoreboard players add green escape_score 1
execute if score green last_distance >= blue last_distance run scoreboard players add green escape_score 1
execute if score blue last_distance >= red last_distance run scoreboard players add blue escape_score 1
execute if score blue last_distance >= yellow last_distance run scoreboard players add blue escape_score 1
execute if score blue last_distance >= green last_distance run scoreboard players add blue escape_score 1

#void team
execute if score red last_distance matches 0 run function origin_escape:decide/minus_1
execute if score yellow last_distance matches 0 run function origin_escape:decide/minus_1
execute if score green last_distance matches 0 run function origin_escape:decide/minus_1
execute if score blue last_distance matches 0 run function origin_escape:decide/minus_1

scoreboard players set countdown countdown 180
scoreboard players add round round 1

tellraw @a "上回合最远距离："
tellraw @a [{"text":"红队：","color":"red"},{"score": {"name": "red","objective": "last_distance"},"color": "red"}]
tellraw @a [{"text":"黄队：","color":"yellow"},{"score": {"name": "yellow","objective": "last_distance"},"color": "yellow"}]
tellraw @a [{"text":"绿队：","color":"green"},{"score": {"name": "green","objective": "last_distance"},"color": "green"}]
tellraw @a [{"text":"蓝队：","color":"blue"},{"score": {"name": "blue","objective": "last_distance"},"color": "blue"}]

execute unless score round round matches 31.. run function origin_escape:countdown/countdown_core_start
execute if score round round matches 31.. run function origin_escape:decide/decide_playoff