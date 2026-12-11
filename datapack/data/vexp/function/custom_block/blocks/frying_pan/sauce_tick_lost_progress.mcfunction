# Se pierde el progreso de la sartén

execute if score @s vexp.cook_time matches 1.. run function vexp:custom_block/blocks/frying_pan/sauce_set_model {model:"vexp:frying_pan_sauce_water"}
execute run scoreboard players set @s vexp.cook_time 0
execute run data modify entity @s data.vexp.cook_time set value 0

# Feedback
execute if score @s vexp.cook_time matches 2.. run function vexp:custom_block/macro/sound {sound:"minecraft:block.fire.extinguish"}
