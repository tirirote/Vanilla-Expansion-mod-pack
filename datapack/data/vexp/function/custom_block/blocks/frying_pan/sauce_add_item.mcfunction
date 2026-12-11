# Añadir item a la sopa
data remove storage vexp:custom_block item_held
data modify storage vexp:custom_block item_held set from entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem
data modify storage vexp:custom_block item_held.count set value 1
data modify entity @s data.vexp.sauce_items append from storage vexp:custom_block item_held

item modify entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand {"function":"minecraft:set_count","count":-1,"add":true}

function vexp:custom_block/blocks/frying_pan/sauce_refresh_visuals
function vexp:custom_block/blocks/frying_pan/sauce_check_recipe
function vexp:custom_block/macro/sound {sound:"minecraft:entity.item_frame.add_item"}
