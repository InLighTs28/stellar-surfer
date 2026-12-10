# Sonne apres un crash (en tant que le Surfer, chaque tick) : plus de surf, des etoiles tournent autour de la tete
resource set @s stlboy:flight_level 0
resource set @s stlboy:flight_vx 0
resource set @s stlboy:flight_vy 0
resource set @s stlboy:flight_vz 0
execute if predicate stlboy:chance_half run particle minecraft:crit ~ ~2.05 ~ 0.25 0.04 0.25 0 1
