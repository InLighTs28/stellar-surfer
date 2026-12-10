# Collision en surf (en tant que le Surfer). #want = vitesse voulue (millieme de bloc/tick) au moment du choc.
# Degats = 2 + vitesse / 120 (0,6 bloc/tick -> 7 ; vitesse max ~1,2 -> 12), type fly_into_wall (Corps astral les reduit
# un peu aux Rangs 2 et 6). Le surf perd tout son elan : il faut relancer.
scoreboard players operation #cd stlboy.tmp = #want stlboy.tmp
scoreboard players set #c120 stlboy.tmp 120
scoreboard players operation #cd stlboy.tmp /= #c120 stlboy.tmp
scoreboard players add #cd stlboy.tmp 2
execute store result storage stlboy:tmp crash.d int 1 run scoreboard players get #cd stlboy.tmp
function stlboy:surf/crash_m with storage stlboy:tmp crash
resource set @s stlboy:flight_level 0
resource set @s stlboy:flight_vx 0
resource set @s stlboy:flight_vy 0
resource set @s stlboy:flight_vz 0
scoreboard players set @s stlboy.bstk 0
# 1.2.8 Impact de comete : on s'ecrase, on ne rebondit pas. Plaque contre la paroi 1 s, puis sonne 1,5 s (lent, sans surf)
resource set @s stlboy:comet_stun 50
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.35 0.55
particle minecraft:explosion ~ ~1 ~ 0.2 0.2 0.2 0 1
title @s subtitle {"translate":"stlboy.surf.stunned","fallback":"Stunned","color":"#FF7A6A"}
title @s times 0 25 10
title @s title {"text":""}
execute store result score @s stlboy.bcd run time query gametime
function stlboy:skills/surface_hurt
playsound minecraft:entity.player.big_fall player @a ~ ~ ~ 0.8 0.8
title @s actionbar {"translate":"stlboy.surf.crash","fallback":"✦ Crash - master your line ✦","color":"#FF7A6A"}
