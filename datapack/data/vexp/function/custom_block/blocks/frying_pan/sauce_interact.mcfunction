# Se ejecuta AS la interaction de la sarten en estado sauce
execute store result score #n vexp.math run data get entity @s data.vexp.sauce_items

# Sopa lista: solo se sirve con bol
execute if entity @s[tag=vexp.frying_pan_sauce_ready] if items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand minecraft:bowl run return run function vexp:custom_block/blocks/frying_pan/sauce_serve
execute if entity @s[tag=vexp.frying_pan_sauce_ready] unless data entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem run function vexp:custom_block/macro/sound {sound:"minecraft:block.lantern.hit"}
execute if entity @s[tag=vexp.frying_pan_sauce_ready] run return 0

# Botella vacia: recuperar el agua
execute if items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand minecraft:glass_bottle run return run function vexp:custom_block/blocks/frying_pan/sauce_remove_water

# Mano vacia: retirar el ultimo ingrediente
execute unless data entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem if score #n vexp.math matches 1.. run return run function vexp:custom_block/blocks/frying_pan/sauce_pop_item

# Feedback mano vacía
execute unless data entity @a[tag=vexp.frying_pan_user,limit=1] SelectedItem unless score #n vexp.math matches 1.. run function vexp:custom_block/macro/sound {sound:"minecraft:block.lantern.hit"}

# Ingrediente permitido
execute if score #n vexp.math matches ..2 if items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand #vexp:frying_pan_sauce_ingredients run function vexp:custom_block/blocks/frying_pan/sauce_add_item
execute if score #n vexp.math matches ..2 unless items entity @a[tag=vexp.frying_pan_user,limit=1] weapon.mainhand #vexp:frying_pan_sauce_ingredients run function vexp:custom_block/macro/sound {sound:"minecraft:block.stone.hit"}

