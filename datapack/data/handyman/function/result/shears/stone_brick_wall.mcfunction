execute \
    if block ~ ~ ~ #minecraft:walls[waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_wall[waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:walls[waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_wall[waterlogged=true]

summon item ~ ~ ~ {Item:{id: moss_carpet, count: 1}}

playsound minecraft:block.moss.break block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:moss_block"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 25

function handyman:durability/process
