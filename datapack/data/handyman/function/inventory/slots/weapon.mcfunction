execute \
   if items entity @s weapon.mainhand #handyman:tools \
    unless items entity @s weapon.mainhand *[minecraft:consumable={}] \
    run item modify entity @s weapon.mainhand {"function":"minecraft:set_components", \
        "components":{"minecraft:consumable":{"consume_seconds":999999,"animation":"none"}}}

execute \
   if items entity @s weapon.offhand #handyman:tools \
    unless items entity @s weapon.offhand *[minecraft:consumable={}] \
    run item modify entity @s weapon.offhand {"function":"minecraft:set_components", \
        "components":{"minecraft:consumable":{"consume_seconds":999999,"animation":"none"}}}
