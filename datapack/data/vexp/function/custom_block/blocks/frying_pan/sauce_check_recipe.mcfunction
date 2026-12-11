# Se ejecuta AS la sarten. Una receta es valida con sus 3 ingredientes distintos presentes.
data remove entity @s data.vexp.sauce_result
data modify entity @s data.vexp.cook_time set value 0
scoreboard players set @s vexp.cook_time 0
function vexp:custom_block/blocks/frying_pan/sauce_set_model {model:"vexp:frying_pan_sauce_water"}

execute store result score #n vexp.math run data get entity @s data.vexp.sauce_items
execute unless score #n vexp.math matches 2..3 run return 0

# Whitelist de recetas
function vexp:custom_block/blocks/frying_pan/sauce_recipes
