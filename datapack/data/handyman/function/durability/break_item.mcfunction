execute \
    unless items entity @s weapon.mainhand #handyman:tools \
    if items entity @s weapon.offhand #handyman:tools \
    run item replace entity @s weapon.offhand with air

execute \
    if items entity @s weapon.mainhand #handyman:tools \
    run item replace entity @s weapon.mainhand with air

playsound minecraft:entity.item.break player @a ~ ~ ~ 1 1 1
