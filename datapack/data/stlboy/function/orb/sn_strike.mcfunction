# Trou de ver frappe (en tant que le marqueur) : il part comme un missile, jusqu'au premier bloc, en emportant son champ
# (tout ce qu'il traverse y entre). Position suivie en centiemes de bloc dans ox/oy/oz comme les orbes.
execute store result score @s stlboy.ox run data get entity @s Pos[0] 100
execute store result score @s stlboy.oy run data get entity @s Pos[1] 100
execute store result score @s stlboy.oz run data get entity @s Pos[2] 100
scoreboard players operation @s stlboy.dx = #lx stlboy.tmp
scoreboard players operation @s stlboy.dy = #ly stlboy.tmp
scoreboard players operation @s stlboy.dz = #lz stlboy.tmp
scoreboard players operation @s stlboy.dx *= #16 stlboy.const
scoreboard players operation @s stlboy.dy *= #16 stlboy.const
scoreboard players operation @s stlboy.dz *= #16 stlboy.const
scoreboard players operation @s stlboy.dx /= #10 stlboy.const
scoreboard players operation @s stlboy.dy /= #10 stlboy.const
scoreboard players operation @s stlboy.dz /= #10 stlboy.const
tag @s add stlboy_shot
playsound stlboy:cosmic.wh_beam_burst player @a ~ ~ ~ 2 0.8
playsound stlboy:cosmic.whoosh player @a ~ ~ ~ 1.5 0.6
