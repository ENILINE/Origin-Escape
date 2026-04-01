#it is the first time i have made mc datapacks, and i am not familiar with mc commands either, so the coding may be confusing. sry for that.

forceload add -10 -10 10 10
forceload add -9999 -1 -10001 1
forceload add 9999 -1 10001 1
forceload add -1 9999 1 10001
forceload add -1 -9999 1 -10001

function origin_escape:core/setup_teams
function origin_escape:core/setup_scoreboard
function origin_escape:core/build_hub

gamerule commandBlockOutput false
gamerule sendCommandFeedback false
gamerule spawnRadius 0

time set 0
team leave @a
advancement revoke @a everything
experience set @a 0 levels
experience set @a 0 points

bossbar remove countdown

schedule clear origin_escape:countdown/countdown_core_prepare
schedule clear origin_escape:countdown/countdown_core_start
schedule clear origin_escape:countdown/play_exp_sound_1
schedule clear origin_escape:countdown/play_exp_sound_2
schedule clear origin_escape:countdown/play_exp_sound_3
schedule clear origin_escape:countdown/title_display
schedule clear origin_escape:warm_up/lava

tp @a 0 200 0 -90 0