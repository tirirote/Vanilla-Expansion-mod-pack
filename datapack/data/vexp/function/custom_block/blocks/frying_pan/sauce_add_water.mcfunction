# Cleanup previo
tag @s remove vexp.frying_pan_sauce_ready

# Sauce state init
tag @s add vexp.frying_pan_sauce_init
data modify entity @s data.vexp.sauce_items set value []
data remove entity @s data.vexp.sauce_result
data modify entity @s data.vexp.sauce_servings set value 0
data modify entity @s data.vexp.cook_time set value 0
scoreboard players set @s vexp.cook_time 0

item replace entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand with glass_bottle 1

function vexp:custom_block/blocks/frying_pan/sauce_set_model {model:"vexp:frying_pan_sauce_water"}
function vexp:custom_block/macro/sound {sound:"minecraft:item.bottle.empty"}
