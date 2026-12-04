# Le surf touche le sol (en tant que le Surfer, appele par flight.land avant la fin du surf) :
# un atterrissage lent est sans danger ; raser le terrain ou s'y ecraser a pleine vitesse fait mal.
execute store result score #vx stlboy.tmp run resource get @s stlboy:flight_vx
execute store result score #vy stlboy.tmp run resource get @s stlboy:flight_vy
execute store result score #vz stlboy.tmp run resource get @s stlboy:flight_vz
execute if score #vx stlboy.tmp matches ..-1 run scoreboard players operation #vx stlboy.tmp *= #cm1 stlboy.const
execute if score #vy stlboy.tmp matches ..-1 run scoreboard players operation #vy stlboy.tmp *= #cm1 stlboy.const
execute if score #vz stlboy.tmp matches ..-1 run scoreboard players operation #vz stlboy.tmp *= #cm1 stlboy.const
scoreboard players operation #want stlboy.tmp = #vx stlboy.tmp
scoreboard players operation #want stlboy.tmp += #vy stlboy.tmp
scoreboard players operation #want stlboy.tmp += #vz stlboy.tmp
execute if score #want stlboy.tmp matches 450.. run function stlboy:surf/crash_try
