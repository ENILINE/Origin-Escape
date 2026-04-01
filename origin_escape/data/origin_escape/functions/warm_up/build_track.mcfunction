fill 10 202 14 15 198 -16 air
fill 9 201 1 9 200 -1 air
fill 9 199 -1 10 199 1 white_concrete
setblock 10 199 2 stripped_crimson_stem[axis=y]
setblock 10 199 -2 stripped_warped_stem[axis=y]
fill 10 200 -3 10 201 -3 barrier
fill 10 200 3 10 201 3 barrier
fill 11 202 -14 13 199 14 barrier hollow
fill 12 199 -13 12 199 13 bedrock
setblock 10 201 -1 oak_wall_sign[facing=west]{Text1:'{"text":"热身小游戏"}', Text2:'{"text":"2名玩家于两侧出生"}', Text3:'{"text":"利用宝藏箱子"}', Text4:'{"text":"合成必要的工具"}'}
setblock 10 201 0 oak_wall_sign[facing=west]{Text1:'{"text":"随后穿越障碍"}', Text2:'{"text":"最先获得岩浆桶者获胜"}'}
setblock 10 201 1 oak_wall_sign[facing=west]{Text1:'{"text":"同时站在两侧的菌柄"}', Text2:'{"text":"按下按钮"}',Text3:'{"text":"即可发起对决"}'}
setblock 13 199 13 bedrock
setblock 14 200 13 bedrock
setblock 14 202 13 bedrock
setblock 13 199 -13 bedrock
setblock 14 200 -13 bedrock
setblock 14 202 -13 bedrock
fill 13 200 -13 13 201 -13 air
fill 13 200 13 13 201 13 air
setblock 12 198 0 barrier
setblock 12 199 0 lava
fill 12 200 12 12 200 11 oak_log[axis=y]
fill 12 200 9 12 200 8 gold_block
fill 12 200 6 12 200 5 gravel
fill 12 200 -12 12 200 -11 oak_log[axis=y]
fill 12 200 -9 12 200 -8 gold_block
fill 12 200 -6 12 200 -5 gravel
setblock 14 201 -13 trapped_chest[facing=west]{LootTable:"chests/buried_treasure"}
setblock 14 201 13 trapped_chest[facing=west]{LootTable:"chests/buried_treasure"}
setblock 15 200 -13 redstone_wall_torch[facing=east]
setblock 15 200 13 redstone_wall_torch[facing=east]
setblock 15 199 -13 command_block[facing=up]{auto: 0b,Command: "function origin_escape:warm_up/chest_blue",TrackOutput: 0b}
setblock 15 199 13 command_block[facing=up]{auto: 0b,Command: "function origin_escape:warm_up/chest_red",TrackOutput: 0b}
setblock 10 199 0 command_block[facing=up]{auto: 0b,Command: "function origin_escape:warm_up/check",TrackOutput: 0b}
setblock 10 200 0 oak_button[face=floor,facing=north]
kill @e[type=item]
function origin_escape:warm_up/lava