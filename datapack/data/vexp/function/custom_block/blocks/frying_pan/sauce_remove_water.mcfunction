# Quitamos el agua al player
#item modify entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand {"function":"minecraft:set_count","count":-1,"add":true}

# Dropeamos todos los items y cleanup de la sartén
function vexp:custom_block/blocks/frying_pan/sauce_drop_items
function vexp:custom_block/blocks/frying_pan/sauce_reset

# Reemplazamos con frasco con agua
item replace entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand with potion[potion_contents={potion:"minecraft:water"}] 1

#data modify storage vexp:custom_block frying_pan_pickup set value {id:"minecraft:potion",count:1,components:{"minecraft:potion_contents":{potion:"minecraft:water"}}}
#function vexp:custom_block/blocks/frying_pan/sauce_give_stored
function vexp:custom_block/macro/sound {sound:"minecraft:item.bottle.fill"}
