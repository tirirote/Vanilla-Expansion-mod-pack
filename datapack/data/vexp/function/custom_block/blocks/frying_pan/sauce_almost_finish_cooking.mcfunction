function vexp:custom_block/blocks/frying_pan/sauce_set_model {model:"vexp:frying_pan_sauce_almost_ready"}

function vexp:custom_block/macro/sound {sound:"minecraft:entity.axolotl.idle_water"}
function vexp:custom_block/macro/sound {sound:"minecraft:block.lantern.hit"}

# Feedback
tag @s add vexp.block.jitter
scoreboard players set @s vexp.block_anim 10
particle campfire_cosy_smoke ^ ^.2 ^ 0.05 0.05 0.05 0 1

