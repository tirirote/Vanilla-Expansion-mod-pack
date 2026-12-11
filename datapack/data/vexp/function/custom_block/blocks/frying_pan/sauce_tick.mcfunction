# Se ejecuta AS la interaction de la sarten en estado sauce

# Animación de flotar items y feedback de partículas
execute if score @s vexp.cook_time matches 2.. run function vexp:custom_block/blocks/frying_pan/sauce_float_anim
execute if score @s vexp.cook_time matches 2.. if score @s vexp.rand matches 1 run particle minecraft:splash ^ ^.2 ^ 0.1 0 0.1 0.01 1
execute if score @s vexp.cook_time matches 2.. if score @s vexp.rand matches 2 run particle minecraft:bubble_pop ^ ^.2 ^ 0.1 0 0.1 0.01 1
execute if score @s vexp.cook_time matches 2.. if score @s vexp.rand matches 2 run function vexp:custom_block/macro/sound {sound:"minecraft:ui.hud.bubble_pop"}

execute unless entity @s[tag=vexp.frying_pan_sauce_ready] if score @s vexp.cook_time matches 2.. if score @s vexp.rand matches 1 run particle smoke ^ ^.2 ^ 0.1 0.05 0.1 0.01 1
execute unless entity @s[tag=vexp.frying_pan_sauce_ready] if score @s vexp.cook_time matches 2.. if score @s vexp.rand matches 3 run particle smoke ^ ^.2 ^ 0.15 0.05 0.15 0.01 3
execute unless entity @s[tag=vexp.frying_pan_sauce_ready] if score @s vexp.cook_time matches 2.. if score @s vexp.rand matches 5 run particle campfire_cosy_smoke ^ ^.2 ^ 0.1 0.05 0.1 0 1

execute if entity @s[tag=vexp.frying_pan_sauce_ready] run return 0
execute unless data entity @s data.vexp.sauce_result run return 0

scoreboard players set #heat vexp.math 0

# Sin calor el progreso se pierde
execute at @s unless block ~ ~-1 ~ #vexp:frying_pan_heat_sources unless block ~ ~-1 ~ #vexp:frying_pan_heat_sources_lit[lit=true] run function vexp:custom_block/blocks/frying_pan/sauce_tick_lost_progress
#execute at @s unless block ~ ~-1 ~ #vexp:frying_pan_heat_sources run function vexp:custom_block/blocks/frying_pan/sauce_tick_lost_progress

scoreboard players add @s vexp.cook_time 1
execute store result entity @s data.vexp.cook_time int 1 run scoreboard players get @s vexp.cook_time

# Terminar de cocinar la sopa
execute if score @s vexp.cook_time matches 300 run function vexp:custom_block/blocks/frying_pan/sauce_almost_finish_cooking
execute if score @s vexp.cook_time matches 600.. run function vexp:custom_block/blocks/frying_pan/sauce_finish_cooking
