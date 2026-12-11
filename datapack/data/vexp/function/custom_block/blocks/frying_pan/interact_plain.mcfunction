# Se ejecuta AS la interaction de la sarten sin agua

# Botella de agua: entra en estado sauce
execute unless data entity @s data.vexp.pan_item if items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand minecraft:potion[minecraft:potion_contents={potion:"minecraft:water"}] run return run function vexp:custom_block/blocks/frying_pan/sauce_add_water

# Mano vacia: recuperar el item guardado
execute unless data entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem unless data entity @s data.vexp.pan_item run function vexp:custom_block/macro/sound {sound:"minecraft:block.lantern.hit"}
execute unless data entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem run function vexp:custom_block/blocks/frying_pan/pickup_cooked_item

# Mano con item: insertar uno si la sarten esta vacia
execute if items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand #vexp:frying_pan_ingredients unless data entity @s data.vexp.pan_item run function vexp:custom_block/blocks/frying_pan/insert_new_item
execute if data entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem unless items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand #vexp:frying_pan_ingredients unless data entity @s data.vexp.pan_item run function vexp:custom_block/macro/sound {sound:"minecraft:block.stone.hit"}
