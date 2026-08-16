execute \
    if block ~ ~ ~ #handyman:shears_alterable \
    run function handyman:check/shears

execute if block ~ ~ ~ #handyman:shears_alterable run return 0

scoreboard players add @s handyman.raycast 1

execute \
    if score @s handyman.raycast matches ..31 positioned ^ ^ ^0.25 \
    run function handyman:raycast/shears
