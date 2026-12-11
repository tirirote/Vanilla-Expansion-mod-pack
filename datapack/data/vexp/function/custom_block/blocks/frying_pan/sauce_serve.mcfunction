# Quitamos 1 bowl
item modify entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand {"function":"minecraft:set_count","count":-1,"add":true}

# Storage set from this block, so it can be given to the player
data modify storage vexp:custom_block frying_pan_pickup set from entity @s data.vexp.sauce_result
function vexp:custom_block/blocks/frying_pan/sauce_give_stored
function vexp:custom_block/macro/sound {sound:"minecraft:item.bottle_fill"}

# Quitamos 1 serving
execute store result score #n vexp.math run data get entity @s data.vexp.sauce_servings
scoreboard players remove #n vexp.math 1
execute store result entity @s data.vexp.sauce_servings int 1 run scoreboard players get #n vexp.math
execute if score #n vexp.math matches ..0 run function vexp:custom_block/blocks/frying_pan/sauce_reset
