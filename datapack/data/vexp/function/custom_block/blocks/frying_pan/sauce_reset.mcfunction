# Vuelve la sarten al estado normal
tag @s remove vexp.frying_pan_sauce_init
tag @s remove vexp.frying_pan_sauce_ready
data remove entity @s data.vexp.sauce_items
data remove entity @s data.vexp.sauce_result
data remove entity @s data.vexp.sauce_servings
data modify entity @s data.vexp.cook_time set value 0
scoreboard players set @s vexp.cook_time 0

function vexp:custom_block/blocks/frying_pan/clear_item_visual
function vexp:custom_block/blocks/frying_pan/sauce_set_model {model:"vexp:frying_pan"}
