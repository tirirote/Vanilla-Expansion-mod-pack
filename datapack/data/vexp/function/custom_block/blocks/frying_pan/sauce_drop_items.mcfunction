# Suelta todos los ingredientes de la sopa (recursivo, maximo 3)
execute unless data entity @s data.vexp.sauce_items[0] run return 0
data modify storage vexp:custom_block frying_pan_pickup set from entity @s data.vexp.sauce_items[0]
data remove entity @s data.vexp.sauce_items[0]
function vexp:custom_block/blocks/frying_pan/sauce_give_stored
function vexp:custom_block/blocks/frying_pan/sauce_drop_items
