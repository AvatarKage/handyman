$execute \
   if items entity @s weapon.mainhand #handyman:tools \
   unless entity @s[gamemode=creative] \
   run item modify entity @s weapon.mainhand {"function":"minecraft:set_components","components":{"minecraft:damage":$(damage)}}

$execute \
   if items entity @s weapon.offhand #handyman:tools \
   unless items entity @s weapon.mainhand #handyman:tools \
   unless entity @s[gamemode=creative] \
   run item modify entity @s weapon.offhand {"function":"minecraft:set_components","components":{"minecraft:damage":$(damage)}}
