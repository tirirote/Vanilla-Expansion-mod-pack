# Se ejecuta AS la interaction de la sarten
# Avanza un tick de coccion y transforma al llegar al tiempo objetivo

execute unless score @s vexp.cook_time matches 0.. run scoreboard players set @s vexp.cook_time 0

function vexp:custom_block/blocks/frying_pan/cookable_whitelist

execute unless score #can_cook vexp.math matches 1.. run scoreboard players set @s vexp.cook_time 0
execute unless score #can_cook vexp.math matches 1.. run data modify entity @s data.vexp.cook_time set value 0

execute if score #can_cook vexp.math matches 1.. run scoreboard players add @s vexp.cook_time 1
execute if score #can_cook vexp.math matches 1.. store result entity @s data.vexp.cook_time int 1 run scoreboard players get @s vexp.cook_time

scoreboard players set #did_cook vexp.math 0

# Transformaciones al completar 60 ticks
execute if score #can_cook vexp.math matches 1.. run function vexp:custom_block/blocks/frying_pan/cooking_items
execute unless score #did_cook vexp.math matches 1 if score @s vexp.cook_time matches 1.. if score @s vexp.rand matches 2 run particle smoke ^ ^.2 ^ 0.1 0.05 0.1 0.01 1
execute unless score #did_cook vexp.math matches 1 if score @s vexp.cook_time matches 1.. if score @s vexp.rand matches 5 run particle smoke ^ ^.2 ^ 0.15 0.05 0.15 0.01 3
execute unless score #did_cook vexp.math matches 1 if score @s vexp.cook_time matches 1.. if score @s vexp.rand matches 7 run particle smoke ^ ^.2 ^ 0.1 0.05 0.1 0.01 1

execute if score #did_cook vexp.math matches 1 run data modify entity @s data.vexp.cook_time set value 0
execute if score #did_cook vexp.math matches 1 run function vexp:custom_block/blocks/frying_pan/spawn_item_visual
execute if score #did_cook vexp.math matches 1 run function vexp:custom_block/macro/sound {sound:"minecraft:entity.experience_orb.pickup"}
execute if score #did_cook vexp.math matches 1 run function vexp:custom_block/macro/sound {sound:"minecraft:entity.generic.extinguish_fire"}
execute if score #did_cook vexp.math matches 1 run particle large_smoke ^ ^.2 ^ 0.1 0.1 0.1 0.01 1

# 4. Añadir animación de jitter
execute if score #did_cook vexp.math matches 1 run tag @s add vexp.block.jitter
execute if score #did_cook vexp.math matches 1 run scoreboard players set @s vexp.block_anim 10
