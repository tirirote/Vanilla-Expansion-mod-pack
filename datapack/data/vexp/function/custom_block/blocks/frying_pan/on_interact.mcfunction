# Se ejecuta AS la interaction de la sarten

# Identificar al jugador que interactua
execute on target run tag @s add vexp.frying_pan_user
data remove storage vexp:custom_block frying_pan_pickup

# El estado se captura antes porque la interaccion puede cambiarlo
scoreboard players set #sauce vexp.math 0
execute if entity @s[tag=vexp.frying_pan_sauce_init] run scoreboard players set #sauce vexp.math 1
execute if score #sauce vexp.math matches 1 run function vexp:custom_block/blocks/frying_pan/sauce_interact
execute if score #sauce vexp.math matches 0 run function vexp:custom_block/blocks/frying_pan/interact_plain

# 4. Añadir animación de jitter
tag @s add vexp.block.jitter
scoreboard players set @s vexp.block_anim 10

# Limpieza
tag @a[tag=vexp.frying_pan_user,limit=1] remove vexp.frying_pan_user
