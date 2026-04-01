gamemode spectator @s
title @s title "原点逃逸已开始，进入旁观者模式"
tellraw @s "游戏规则：团队合作，尽快远离原点"
bossbar set countdown players @s
team join white @s