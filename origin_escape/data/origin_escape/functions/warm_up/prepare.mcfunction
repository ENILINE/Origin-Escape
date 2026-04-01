tp @a[tag=blue] 12.5 200 -12.5 -90 0
tp @a[tag=red] 12.5 200 13.5 -90 0
effect clear @a[tag=blue]
effect clear @a[tag=red]
clear @a[tag=blue]
clear @a[tag=red]
scoreboard players set @a[tag=blue] team_members 0
scoreboard players set @a[tag=red] team_members 0
effect give @a[tag=blue] resistance 100000 5 true
effect give @a[tag=red] resistance 100000 5 true
advancement revoke @a[tag=blue] everything
advancement revoke @a[tag=red] everything
function origin_escape:warm_up/clear_sign
schedule function origin_escape:countdown/play_exp_sound_1 1s
schedule function origin_escape:warm_up/start 3s