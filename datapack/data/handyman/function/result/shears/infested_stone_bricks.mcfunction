setblock ~ ~ ~ minecraft:infested_stone_bricks

summon item ~ ~ ~ {Item:{id: moss_carpet, count: 2}}

playsound minecraft:block.moss.break block @a[distance=..12] \
    ~ ~ ~ 1 0.5

particle minecraft:block{block_state:"minecraft:moss_block"} \
    ~ ~ ~ 0.45 0.45 0.45 0.05 25

function handyman:durability/process
