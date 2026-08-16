setblock ~ ~ ~ minecraft:cracked_nether_bricks

playsound minecraft:block.nether_bricks.hit block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:cracked_nether_bricks"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 50

function handyman:durability/process
