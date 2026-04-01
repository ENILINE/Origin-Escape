scoreboard players enable @s tp
execute if score @s[team=red] tp matches 1 run tp @s @a[team=red,distance=10000..,sort=random,limit=1]
execute if score @s[team=yellow] tp matches 1 run tp @s @r[team=yellow,distance=10000..,sort=random,limit=1]
execute if score @s[team=green] tp matches 1 run tp @s @r[team=green,distance=10000..,sort=random,limit=1]
execute if score @s[team=blue] tp matches 1 run tp @s @r[team=blue,distance=10000..,sort=random,limit=1]
scoreboard players set @s tp 0