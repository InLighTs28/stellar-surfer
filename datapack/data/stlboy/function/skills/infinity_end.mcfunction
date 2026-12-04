# Fin de la Distance infinie (en tant que le Surfer) : les projectiles retenus retombent
execute as @e[tag=stlboy_inf_held,distance=..8] run data merge entity @s {NoGravity:0b}
tag @e[tag=stlboy_inf_held,distance=..8] remove stlboy_inf_held
playsound stlboy:cosmic.off player @a ~ ~ ~ 0.42 1.15
