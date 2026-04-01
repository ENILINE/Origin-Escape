schedule clear origin_escape:countdown/countdown_core_prepare

team modify red collisionRule always
team modify yellow collisionRule always
team modify blue collisionRule always
team modify green collisionRule always

gamemode survival @a[team=!,team=!white]
effect clear @a[team=!,team=!white]
effect give @a[team=!,team=!white] resistance 30 5 false
time set 0

fill 9999 199 -1 10001 199 1 minecraft:red_concrete
fill -10001 199 -1 -9999 199 1 minecraft:green_concrete
fill -1 199 9999 1 199 10001 minecraft:blue_concrete
fill -1 199 -10001 1 199 -9999 minecraft:yellow_concrete

fill 9999 200 -1 10001 202 1 minecraft:air
fill -10001 200 -1 -9999 202 1 minecraft:air
fill -1 200 9999 1 202 10001 minecraft:air
fill -1 200 -10001 1 202 -9999 minecraft:air

fill -1 201 -1 1 201 1 minecraft:barrier
setblock 0 201 0 minecraft:air
#in case something unpredictable happens after death

setblock 10000 199 0 glowstone
setblock -10000 199 0 glowstone
setblock 0 199 10000 glowstone
setblock 0 199 -10000 glowstone

bossbar set minecraft:countdown max 180
bossbar set minecraft:countdown value 180
scoreboard players set countdown countdown 180
bossbar set minecraft:countdown name {"text":"距离下次结算: ","extra":[{"score":{"name":"countdown","objective":"countdown"}},{"text":"秒"}]}
function origin_escape:countdown/countdown_core_start