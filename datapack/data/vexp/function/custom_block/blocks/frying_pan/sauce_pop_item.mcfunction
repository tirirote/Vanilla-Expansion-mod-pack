# Dar el ultimo item de la pila al player
data modify storage vexp:custom_block frying_pan_pickup set from entity @s data.vexp.sauce_items[-1]
data remove entity @s data.vexp.sauce_items[-1]
function vexp:custom_block/blocks/frying_pan/sauce_give_stored

function vexp:custom_block/blocks/frying_pan/sauce_refresh_visuals
function vexp:custom_block/blocks/frying_pan/sauce_check_recipe
function vexp:custom_block/macro/sound {sound:"minecraft:entity.item.pickup"}
