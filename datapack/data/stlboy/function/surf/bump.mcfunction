# Surf : heurter un mur, un arbre, un plafond (en tant que le Surfer, chaque tick ou le surf le propulse).
# On compare la vitesse voulue par le surf (resources flight_vx/vy/vz, en millieme de bloc/tick) au deplacement reel
# (position du serveur). Bloque a moins de 45 % pendant 2 ticks d affilee ET un bloc touche du cote ou il pousse
# (surf.wall_hit, drapeaux poses par flight.json) = collision -> surf/crash. Sans bloc, c est du lag serveur.
execute store result score #px stlboy.tmp run data get entity @s Pos[0] 1000
execute store result score #py stlboy.tmp run data get entity @s Pos[1] 1000
execute store result score #pz stlboy.tmp run data get entity @s Pos[2] 1000
execute store result score #gt stlboy.tmp run time query gametime
scoreboard players remove #gt stlboy.tmp 1
# premier tick d'une serie (debut du surf, retour apres une pause) : on memorise seulement
execute unless score @s stlboy.blast = #gt stlboy.tmp run scoreboard players set @s stlboy.bstk 0
execute unless score @s stlboy.blast = #gt stlboy.tmp run return run function stlboy:surf/bump_store
# deplacement reel |dx|+|dy|+|dz|
scoreboard players operation #dx stlboy.tmp = #px stlboy.tmp
scoreboard players operation #dx stlboy.tmp -= @s stlboy.bqx
scoreboard players operation #dy stlboy.tmp = #py stlboy.tmp
scoreboard players operation #dy stlboy.tmp -= @s stlboy.bqy
scoreboard players operation #dz stlboy.tmp = #pz stlboy.tmp
scoreboard players operation #dz stlboy.tmp -= @s stlboy.bqz
execute if score #dx stlboy.tmp matches ..-1 run scoreboard players operation #dx stlboy.tmp *= #cm1 stlboy.const
execute if score #dy stlboy.tmp matches ..-1 run scoreboard players operation #dy stlboy.tmp *= #cm1 stlboy.const
execute if score #dz stlboy.tmp matches ..-1 run scoreboard players operation #dz stlboy.tmp *= #cm1 stlboy.const
scoreboard players operation #got stlboy.tmp = #dx stlboy.tmp
scoreboard players operation #got stlboy.tmp += #dy stlboy.tmp
scoreboard players operation #got stlboy.tmp += #dz stlboy.tmp
# vitesse voulue |vx|+|vy|+|vz|
execute store result score #vx stlboy.tmp run resource get @s stlboy:flight_vx
execute store result score #vy stlboy.tmp run resource get @s stlboy:flight_vy
execute store result score #vz stlboy.tmp run resource get @s stlboy:flight_vz
execute if score #vx stlboy.tmp matches ..-1 run scoreboard players operation #vx stlboy.tmp *= #cm1 stlboy.const
execute if score #vy stlboy.tmp matches ..-1 run scoreboard players operation #vy stlboy.tmp *= #cm1 stlboy.const
execute if score #vz stlboy.tmp matches ..-1 run scoreboard players operation #vz stlboy.tmp *= #cm1 stlboy.const
scoreboard players operation #want stlboy.tmp = #vx stlboy.tmp
scoreboard players operation #want stlboy.tmp += #vy stlboy.tmp
scoreboard players operation #want stlboy.tmp += #vz stlboy.tmp
# bloque ? got x 100 < want x 45
scoreboard players operation #g100 stlboy.tmp = #got stlboy.tmp
scoreboard players operation #g100 stlboy.tmp *= #c100 stlboy.const
scoreboard players operation #w45 stlboy.tmp = #want stlboy.tmp
scoreboard players set #c45 stlboy.tmp 45
scoreboard players operation #w45 stlboy.tmp *= #c45 stlboy.tmp
execute if score #want stlboy.tmp matches 300.. if score #g100 stlboy.tmp < #w45 stlboy.tmp run scoreboard players add @s stlboy.bstk 1
execute unless score #want stlboy.tmp matches 300.. run scoreboard players set @s stlboy.bstk 0
execute if score #g100 stlboy.tmp >= #w45 stlboy.tmp run scoreboard players set @s stlboy.bstk 0
execute if score @s stlboy.bstk matches 2.. run function stlboy:surf/wall_hit
function stlboy:surf/bump_store
