execute \
    if block ~ ~ ~ #minecraft:fences[waterlogged=false] \
    run setblock ~ ~ ~ minecraft:dark_oak_fence[waterlogged=false,north=false,south=false,east=false,west=false] strict

execute \
    if block ~ ~ ~ #minecraft:fences[waterlogged=true] \
    run setblock ~ ~ ~ minecraft:dark_oak_fence[waterlogged=true,north=false,south=false,east=false,west=false] strict

playsound minecraft:item.axe.strip block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:dark_oak_fence"} \
    ~ ~ ~ 0.15 0.15 0.15 0.05 15

function handyman:durability/process
