# Les monstres reperent le Surfer de plus loin (en tant que le monstre, chaque seconde tant qu'un Surfer brille a 48 blocs)
# le bonus s'eteint 2 s apres (aura/glow_decay, tick global)
execute unless entity @s[tag=stlboy_glow] run attribute @s minecraft:generic.follow_range modifier add stlboy:star_glow 12 add_value
tag @s add stlboy_glow
scoreboard players set @s stlboy.glow 4
