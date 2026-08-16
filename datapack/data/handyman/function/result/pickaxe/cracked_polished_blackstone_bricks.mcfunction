setblock ~ ~ ~ minecraft:cracked_polished_blackstone_bricks

playsound minecraft:block.stone.hit block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:cracked_polished_blackstone_bricks"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 50

function handyman:durability/process
