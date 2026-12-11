tag @s add vexp.frying_pan_sauce_ready
data modify entity @s data.vexp.sauce_servings set value 3
function vexp:custom_block/blocks/frying_pan/sauce_set_model {model:"vexp:frying_pan_sauce_ready"}

function vexp:custom_block/macro/sound {sound:"minecraft:entity.experience_orb.pickup"}
function vexp:custom_block/macro/sound {sound:"minecraft:block.lantern.hit"}
function vexp:custom_block/macro/sound {sound:"minecraft:block.fire.extinguish"}

# Feedback
tag @s add vexp.block.jitter
scoreboard players set @s vexp.block_anim 10
particle campfire_cosy_smoke ^ ^.2 ^ 0.05 0.05 0.05 0 1

