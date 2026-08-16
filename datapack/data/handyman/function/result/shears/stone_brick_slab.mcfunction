execute \
    if block ~ ~ ~ #minecraft:slabs[type=bottom,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_slab[type=bottom,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:slabs[type=top,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_slab[type=top,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:slabs[type=double,waterlogged=false] \
    run setblock ~ ~ ~ minecraft:stone_brick_slab[type=double,waterlogged=false]

execute \
    if block ~ ~ ~ #minecraft:slabs[type=bottom,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_slab[type=bottom,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:slabs[type=top,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_slab[type=top,waterlogged=true]

execute \
    if block ~ ~ ~ #minecraft:slabs[type=double,waterlogged=true] \
    run setblock ~ ~ ~ minecraft:stone_brick_slab[type=double,waterlogged=true]

summon item ~ ~ ~ {Item:{id: moss_carpet, count: 1}}

playsound minecraft:block.moss.break block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:moss_block"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 25

function handyman:durability/process
