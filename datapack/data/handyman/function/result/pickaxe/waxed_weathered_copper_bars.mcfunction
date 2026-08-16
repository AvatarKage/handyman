execute \
    if block ~ ~ ~ #minecraft:bars[waterlogged=false] \
    run setblock ~ ~ ~ minecraft:waxed_weathered_copper_bars[waterlogged=false,north=false,south=false,east=false,west=false] strict

execute \
    if block ~ ~ ~ #minecraft:bars[waterlogged=true] \
    run setblock ~ ~ ~ minecraft:waxed_weathered_copper_bars[waterlogged=true,north=false,south=false,east=false,west=false] strict

playsound minecraft:block.iron.hit block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:waxed_weathered_copper_bars"} \
    ~ ~ ~ 0.15 0.15 0.15 0.05 15

function handyman:durability/process
