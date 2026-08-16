execute \
    if block ~ ~ ~ #minecraft:walls[waterlogged=false] \
    run setblock ~ ~ ~ minecraft:polished_blackstone_brick_wall[waterlogged=false,north=none,south=none,east=none,west=none] strict

execute \
    if block ~ ~ ~ #minecraft:walls[waterlogged=true] \
    run setblock ~ ~ ~ minecraft:polished_blackstone_brick_wall[waterlogged=true,north=none,south=none,east=none,west=none] strict

playsound minecraft:block.stone.hit block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:polished_blackstone_brick_wall"} \
    ~ ~ ~ 0.15 0.15 0.15 0.05 15

function handyman:durability/process