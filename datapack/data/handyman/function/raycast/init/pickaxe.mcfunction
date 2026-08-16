advancement revoke @s only handyman:using_pickaxe

scoreboard players set @s handyman.raycast 0

execute \
    anchored eyes positioned ^ ^ ^0.5 \
    run function handyman:raycast/pickaxe
