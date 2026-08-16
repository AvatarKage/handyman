scoreboard players set @s handyman.durability -1
scoreboard players set @s handyman.max_durability 0

execute store result score @s handyman.roll run random value 1..100

execute \
   if items entity @s weapon.mainhand #handyman:tools \
   if items entity @s weapon.mainhand *[enchantments={"minecraft:unbreaking":1}] \
   if score @s handyman.roll matches 1..50 run return 0

execute \
   if items entity @s weapon.mainhand #handyman:tools \
   if items entity @s weapon.mainhand *[enchantments={"minecraft:unbreaking":2}] \
   if score @s handyman.roll matches 1..66 run return 0

execute \
   if items entity @s weapon.mainhand #handyman:tools \
   if items entity @s weapon.mainhand *[enchantments={"minecraft:unbreaking":3}] \
   if score @s handyman.roll matches 1..75 run return 0

execute \
   unless items entity @s weapon.mainhand #handyman:tools \
   if items entity @s weapon.offhand #handyman:tools \
   if items entity @s weapon.offhand *[enchantments={"minecraft:unbreaking":1}] \
   if score @s handyman.roll matches 1..50 run return 0

execute \
   unless items entity @s weapon.mainhand #handyman:tools \
   if items entity @s weapon.offhand #handyman:tools \
   if items entity @s weapon.offhand *[enchantments={"minecraft:unbreaking":2}] \
   if score @s handyman.roll matches 1..66 run return 0

execute \
   unless items entity @s weapon.mainhand #handyman:tools \
   if items entity @s weapon.offhand #handyman:tools \
   if items entity @s weapon.offhand *[enchantments={"minecraft:unbreaking":3}] \
   if score @s handyman.roll matches 1..75 run return 0

execute \
   if items entity @s weapon.mainhand #handyman:tools \
   unless items entity @s weapon.mainhand *[minecraft:unbreakable={}] \
   unless entity @s[gamemode=creative] \
   store result score @s handyman.durability \
   run data get entity @s SelectedItem.components."minecraft:damage" 1

execute \
   if score @s handyman.durability matches 0.. \
   store result score @s handyman.max_durability \
   run data get entity @s SelectedItem.components."minecraft:max_damage" 1

execute \
   if score @s handyman.durability matches -1 \
   if items entity @s weapon.offhand #handyman:tools \
   unless items entity @s weapon.offhand *[minecraft:unbreakable={}] \
   unless entity @s[gamemode=creative] \
   store result score @s handyman.max_durability \
   run data get entity @s equipment.offhand.components."minecraft:max_damage" 1

execute \
   if score @s handyman.durability matches -1 \
   if items entity @s weapon.offhand #handyman:tools \
   unless items entity @s weapon.offhand *[minecraft:unbreakable={}] \
   unless entity @s[gamemode=creative] \
   store result score @s handyman.durability \
   run data get entity @s equipment.offhand.components."minecraft:damage" 1

execute \
   if score @s handyman.durability matches 0.. \
   run scoreboard players add @s handyman.durability 1

execute \
   if score @s handyman.max_durability matches 1.. \
   if score @s handyman.durability >= @s handyman.max_durability \
   run scoreboard players set @s handyman.durability -2

execute \
   if score @s handyman.durability matches -2 \
   run function handyman:durability/break_item

execute \
   if score @s handyman.durability matches 0.. \
      store result storage handyman:cache damage int 1 \
      run scoreboard players get @s handyman.durability

execute \
   if score @s handyman.durability matches 0.. \
   run function handyman:durability/apply_damage with storage handyman:cache
