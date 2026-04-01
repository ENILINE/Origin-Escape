setworldspawn 0 200 0
fill -16 198 -16 15 205 15 air
fill -8 199 8 8 199 -8 minecraft:white_concrete
fill -9 201 9 -9 200 -9 minecraft:barrier
fill 9 201 -9 -9 200 -9 minecraft:barrier
fill 9 201 -9 9 200 9 minecraft:barrier
fill 9 201 9 -9 200 9 minecraft:barrier
fill -1 199 -6 1 199 -4 minecraft:yellow_concrete
fill 4 199 -1 6 199 1 minecraft:red_concrete
fill 1 199 4 -1 199 6 minecraft:blue_concrete
fill -4 199 1 -6 199 -1 minecraft:green_concrete
setblock 0 205 0 minecraft:command_block[facing=up]{auto: 0b,Command: "function origin_escape:core/prepare",TrackOutput: 0b}
setblock 0 204 0 oak_button[face=ceiling]

kill @e[type=item]