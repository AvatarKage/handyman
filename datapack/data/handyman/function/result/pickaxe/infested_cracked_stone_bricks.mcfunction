setblock ~ ~ ~ minecraft:infested_cracked_stone_bricks

playsound minecraft:block.stone.hit block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:infested_cracked_stone_bricks"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 50

function handyman:durability/process
