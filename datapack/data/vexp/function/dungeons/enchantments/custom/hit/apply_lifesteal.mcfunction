# Lifesteal I/II: grant regeneration to attacker on hit.
execute if score @s vexp.enchant.lifesteal matches 1 run effect give @s minecraft:regeneration 5 0 true
execute if score @s vexp.enchant.lifesteal matches 2.. run effect give @s minecraft:regeneration 5 1 true

# Feedback
execute as @e[tag=vexp.hitted,limit=1] at @s positioned ~ ~1 ~ run function vexp:dungeons/fx/enchantments/health_steal
