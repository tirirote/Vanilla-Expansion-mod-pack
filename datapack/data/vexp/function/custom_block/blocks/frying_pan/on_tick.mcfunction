# Se ejecuta AS la interaction de la sarten

# Random for particles
execute store result score @s vexp.rand run random value 0..30

# Estado sauce: logica propia
execute if entity @s[tag=vexp.frying_pan_sauce_init] run return run function vexp:custom_block/blocks/frying_pan/sauce_tick

# Si no hay item dentro, reiniciamos el timer
execute unless data entity @s data.vexp.pan_item run data modify entity @s data.vexp.cook_time set value 0

# Solo cocinamos si hay una fuente de calor compatible debajo
execute if data entity @s data.vexp.pan_item at @s if block ~ ~-1 ~ #vexp:frying_pan_heat_sources_lit[lit=true] run function vexp:custom_block/blocks/frying_pan/try_cook
execute if data entity @s data.vexp.pan_item at @s if block ~ ~-1 ~ #vexp:frying_pan_heat_sources run function vexp:custom_block/blocks/frying_pan/try_cook

# Si no hay fuente de calor, se enfria el progreso
execute if data entity @s data.vexp.pan_item at @s unless block ~ ~-1 ~ #vexp:frying_pan_heat_sources_lit[lit=true] unless block ~ ~-1 ~ #vexp:frying_pan_heat_sources run data modify entity @s data.vexp.cook_time set value 0
