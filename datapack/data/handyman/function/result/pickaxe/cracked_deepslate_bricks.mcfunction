setblock ~ ~ ~ minecraft:cracked_deepslate_bricks

playsound minecraft:block.deepslate_bricks.hit block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:cracked_deepslate_bricks"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 50

function handyman:durability/process
