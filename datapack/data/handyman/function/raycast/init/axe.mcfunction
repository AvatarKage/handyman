advancement revoke @s only handyman:using_axe

scoreboard players set @s handyman.raycast 0

execute \
    anchored eyes positioned ^ ^ ^0.5 \
    run function handyman:raycast/axe
