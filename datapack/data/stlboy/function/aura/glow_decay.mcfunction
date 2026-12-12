# Fin de la lueur (en tant que le monstre, toutes les 10 ticks) : plus de Surfer brillant a proximite = detection normale
scoreboard players remove @s stlboy.glow 1
execute if score @s stlboy.glow matches 1.. run return 0
attribute @s minecraft:generic.follow_range modifier remove stlboy:star_glow
tag @s remove stlboy_glow
scoreboard players reset @s stlboy.glow
