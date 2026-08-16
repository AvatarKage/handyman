execute \
    if block ~ ~ ~ #minecraft:stairs[facing=north,half=bottom,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=north,half=bottom,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=south,half=bottom,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=south,half=bottom,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=east,half=bottom,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=east,half=bottom,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=west,half=bottom,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=west,half=bottom,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=north,half=bottom,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=north,half=bottom,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=south,half=bottom,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=south,half=bottom,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=east,half=bottom,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=east,half=bottom,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=west,half=bottom,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=west,half=bottom,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=north,half=top,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=north,half=top,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=south,half=top,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=south,half=top,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=east,half=top,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=east,half=top,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=west,half=top,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=west,half=top,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=north,half=top,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=north,half=top,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=south,half=top,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=south,half=top,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=east,half=top,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=east,half=top,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:stairs[facing=west,half=top,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_stairs[facing=west,half=top,waterlogged=true]

summon item ~ ~ ~ {Item:{id: moss_carpet, count: 1}}

playsound minecraft:block.moss.break block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:moss_block"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 25

function handyman:durability/process
