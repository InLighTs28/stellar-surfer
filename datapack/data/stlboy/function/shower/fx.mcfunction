# Etoile filante dans le ciel du Surfer (en tant que lui, la nuit, sous le ciel ; 1 fois sur 4)
execute unless predicate stlboy:chance_quarter run return 0
execute store result score #sr stlboy.tmp run random value 0..5
execute if score #sr stlboy.tmp matches 0 run function stlboy:shower/streak {x:18,z:-10,vx:-1.0,vz:0.4}
execute if score #sr stlboy.tmp matches 1 run function stlboy:shower/streak {x:-20,z:6,vx:1.0,vz:-0.2}
execute if score #sr stlboy.tmp matches 2 run function stlboy:shower/streak {x:6,z:22,vx:-0.3,vz:-1.0}
execute if score #sr stlboy.tmp matches 3 run function stlboy:shower/streak {x:-8,z:-24,vx:0.5,vz:1.0}
execute if score #sr stlboy.tmp matches 4 run function stlboy:shower/streak {x:26,z:14,vx:-1.0,vz:-0.5}
execute if score #sr stlboy.tmp matches 5 run function stlboy:shower/streak {x:-16,z:-16,vx:0.8,vz:0.8}
