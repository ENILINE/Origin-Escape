title @a[team=red] title {"text":"原点逃逸即将开始","color":"red"}
title @a[team=red] subtitle {"text":"你将有40s的时间观察地形和商议策略","color":"red"}
title @a[team=yellow] title {"text":"原点逃逸即将开始","color":"yellow"}
title @a[team=yellow] subtitle {"text":"你将有40s的时间观察地形和商议策略","color":"yellow"}
title @a[team=blue] title {"text":"原点逃逸即将开始","color":"blue"}
title @a[team=blue] subtitle {"text":"你将有40s的时间观察地形和商议策略","color":"blue"}
title @a[team=green] title {"text":"原点逃逸即将开始","color":"green"}
title @a[team=green] subtitle {"text":"你将有40s的时间观察地形和商议策略","color":"green"}

title @a[team=white] title {"text":"原点逃逸即将开始","color":"white"}
title @a[team=white] subtitle {"text":"您没有加入任何队伍，已进入旁观者模式","color":"white"}
gamemode spectator @a[team=white]

execute as @a[team=red] run function origin_escape:player/tp_red_spawn
execute as @a[team=yellow] run function origin_escape:player/tp_yellow_spawn
execute as @a[team=green] run function origin_escape:player/tp_green_spawn
execute as @a[team=blue] run function origin_escape:player/tp_blue_spawn

fill 9999 199 -1 10001 202 1 minecraft:barrier hollow
fill -10001 199 -1 -9999 202 1 minecraft:barrier hollow
fill -1 199 9999 1 202 10001 minecraft:barrier hollow
fill -1 199 -10001 1 202 -9999 minecraft:barrier hollow

setblock 0 204 0 minecraft:air
setblock 0 205 0 minecraft:air

function origin_escape:core/lectern

scoreboard players set bool_started bool_started 1
scoreboard objectives setdisplay sidebar escape_score
scoreboard objectives add countdown dummy
scoreboard players set countdown countdown 40
scoreboard players set round round 1
scoreboard players enable @a tp

tag @a remove blue
tag @a remove red
clear @a
execute as @a run function origin_escape:handle_around_hub/give_written_book

bossbar add countdown ""
bossbar set minecraft:countdown max 40
bossbar set minecraft:countdown players @a
bossbar set minecraft:countdown value 40
bossbar set minecraft:countdown name {"text":"出发倒计时: ","extra":[{"score":{"name":"countdown","objective":"countdown"}}]}

advancement revoke @a[team=!,team=!white] everything
effect clear @a
experience set @a 0 levels
experience set @a 0 points
effect give @a[team=!,team=!white] resistance 1000000 5 true
effect give @a[team=!,team=!white] invisibility 1000000 0 true
effect give @a[team=!,team=!white] saturation 1000000 0 true

execute as @a at @s run playsound minecraft:entity.ender_dragon.ambient master @s ~ ~ ~ 2 1
function origin_escape:countdown/countdown_core_prepare