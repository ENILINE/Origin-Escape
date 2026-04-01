execute as @s[tag=blue] run tellraw @a [{"text":"热身：蓝方获胜","color":"blue"}]
execute as @s[tag=red] run tellraw @a [{"text":"热身：红方获胜","color":"red"}]
schedule function origin_escape:warm_up/return_2_normal 0.5s
schedule function origin_escape:warm_up/build_track 1s
setblock 0 204 0 oak_button[face=ceiling]