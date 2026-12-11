# 1.2.10 Un vrai mur ? (en tant que le Surfer, appele par surf.bump quand le deplacement reel s'effondre)
# Le serveur peut perdre des positions (lag, "Can't keep up", paquets groupes, chunks) : sans bloc touche du cote ou le
# surf pousse, ce n'est pas un choc. On exige un contact bloc (drapeaux de surf.wall_reset) sur un axe ou la vitesse
# voulue va dans ce sens et pese au moins 0,1 bloc/tick. #vx/#vy/#vz = vitesses signees (millieme de bloc/tick).
execute store result score #vx stlboy.tmp run resource get @s stlboy:flight_vx
execute store result score #vy stlboy.tmp run resource get @s stlboy:flight_vy
execute store result score #vz stlboy.tmp run resource get @s stlboy:flight_vz
execute if score #wxp stlboy.tmp matches 1 if score #vx stlboy.tmp matches 100.. run return run function stlboy:surf/crash_try
execute if score #wxn stlboy.tmp matches 1 if score #vx stlboy.tmp matches ..-100 run return run function stlboy:surf/crash_try
execute if score #wyp stlboy.tmp matches 1 if score #vy stlboy.tmp matches 100.. run return run function stlboy:surf/crash_try
execute if score #wyn stlboy.tmp matches 1 if score #vy stlboy.tmp matches ..-100 run return run function stlboy:surf/crash_try
execute if score #wzp stlboy.tmp matches 1 if score #vz stlboy.tmp matches 100.. run return run function stlboy:surf/crash_try
execute if score #wzn stlboy.tmp matches 1 if score #vz stlboy.tmp matches ..-100 run return run function stlboy:surf/crash_try
# pas de bloc devant : faux blocage (lag) -> on oublie la serie
scoreboard players set @s stlboy.bstk 0
