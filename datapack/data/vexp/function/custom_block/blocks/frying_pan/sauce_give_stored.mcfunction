# Suelta sobre la sarten el item guardado en frying_pan_pickup
execute at @s run summon item ~ ~0.5 ~ {Tags:["vexp.frying_pan.loot"],PickupDelay:0,Item:{id:"minecraft:stone",count:1}}
execute as @e[type=item,tag=vexp.frying_pan.loot,sort=nearest,limit=1,distance=..1] run data modify entity @s Item set from storage vexp:custom_block frying_pan_pickup
tag @e[type=item,tag=vexp.frying_pan.loot,distance=..1] remove vexp.frying_pan.loot
