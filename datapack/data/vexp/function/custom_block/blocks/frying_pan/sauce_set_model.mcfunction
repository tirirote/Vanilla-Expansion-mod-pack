scoreboard players operation #temp vexp.id = @s vexp.id
$execute as @e[type=item_display,tag=vexp.custom_block.display,distance=..1.5] if score @s vexp.id = #temp vexp.id run data modify entity @s item.components."minecraft:custom_model_data".strings set value ["$(model)"]
