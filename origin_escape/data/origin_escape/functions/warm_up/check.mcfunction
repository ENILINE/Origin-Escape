tag @a remove blue
tag @a remove red
execute positioned 10.5 200 -1.5 run tag @p[distance=..0.7] add blue
execute positioned 10.5 200 2.5 run tag @p[distance=..0.7] add red
execute if entity @a[tag=blue] if entity @a[tag=red] run function origin_escape:warm_up/prepare
execute unless entity @a[tag=blue] if entity @a[tag=red] run tellraw @a "热身：未检测到蓝方"
execute if entity @a[tag=blue] unless entity @a[tag=red] run tellraw @a "热身：未检测到红方"
execute unless entity @a[tag=blue] unless entity @a[tag=red] run tellraw @a "请站在两侧的菌柄，按下按钮即可发起热身对决"