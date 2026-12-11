# Se ejecuta AS la interaction de la sarten

# Soltar item interno si existe
data remove storage vexp:custom_block frying_pan_break_item
execute if data entity @s data.vexp.pan_item run data modify storage vexp:custom_block frying_pan_break_item set from entity @s data.vexp.pan_item
execute if data entity @s data.vexp.pan_item at @s run summon item ~ ~ ~ {Tags:["vexp.frying_pan.loot"],Item:{id:"minecraft:stone",count:1}}
execute if data storage vexp:custom_block frying_pan_break_item as @e[type=item,tag=vexp.frying_pan.loot,sort=nearest,limit=1,distance=..1] run data modify entity @s Item set from storage vexp:custom_block frying_pan_break_item
execute as @e[type=item,tag=vexp.frying_pan.loot,sort=nearest,limit=1,distance=..1] at @s run function vexp:utils/motion/apply_random_motion {"range":10,"scale":0.01}
tag @e[type=item,tag=vexp.frying_pan.loot,sort=nearest,limit=1,distance=..1] remove vexp.frying_pan.loot

execute if entity @s[tag=vexp.frying_pan_sauce_init] unless entity @s[tag=vexp.frying_pan_sauce_ready] run function vexp:custom_block/blocks/frying_pan/sauce_drop_items

# Limpiar visual interno
function vexp:custom_block/blocks/frying_pan/clear_item_visual
