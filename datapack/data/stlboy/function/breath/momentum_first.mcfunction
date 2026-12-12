# 1re pulsation d'un tir (en tant que le joueur) : lance en surf rapide = pulsation rapide (#mv 3) + bonus net (#mvf, +0,4 en plus du +0,1)
# vitesse voulue par le surf (flight_vx/vy/vz, millieme de bloc/tick, comme surf/bump) : ne depend pas du lag du serveur
# seuil 300 = 1,5 bloc en 5 ticks, le meme que #mv 3 entre deux pulsations
execute store result score #fa stlboy.tmp run resource get @s stlboy:flight_armed
execute unless score #fa stlboy.tmp matches 1 run return 0
execute store result score #vx stlboy.tmp run resource get @s stlboy:flight_vx
execute store result score #vy stlboy.tmp run resource get @s stlboy:flight_vy
execute store result score #vz stlboy.tmp run resource get @s stlboy:flight_vz
execute if score #vx stlboy.tmp matches ..-1 run scoreboard players operation #vx stlboy.tmp *= #cm1 stlboy.const
execute if score #vy stlboy.tmp matches ..-1 run scoreboard players operation #vy stlboy.tmp *= #cm1 stlboy.const
execute if score #vz stlboy.tmp matches ..-1 run scoreboard players operation #vz stlboy.tmp *= #cm1 stlboy.const
scoreboard players operation #vx stlboy.tmp += #vy stlboy.tmp
scoreboard players operation #vx stlboy.tmp += #vz stlboy.tmp
execute if score #vx stlboy.tmp matches 300.. run scoreboard players set #mvf stlboy.tmp 1
execute if score #mvf stlboy.tmp matches 1 run scoreboard players set #mv stlboy.tmp 3
