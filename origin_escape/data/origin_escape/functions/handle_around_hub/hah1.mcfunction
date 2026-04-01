clear @s
function origin_escape:handle_around_hub/give_written_book
team join white @s
tp @s 0 200 0 -90 0
gamemode adventure @s
effect clear @s
advancement revoke @s everything
scoreboard players set @s end_game_options 0
scoreboard players set @s tp 0
effect give @s resistance 1000000 5 true
effect give @s saturation 1000000 0 true
effect give @s weakness 1000000 0 true
effect give @s glowing 1000000 0 true
