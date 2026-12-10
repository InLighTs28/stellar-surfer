# Pose le sanctuaire $(id) au sol, a ($(x), $(z)) du joueur, jamais sur l'eau ni la lave ; macro : $(x), $(z), $(id)
$execute positioned ~$(x) ~ ~$(z) positioned over motion_blocking_no_leaves if loaded ~ ~ ~ unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function stlboy:shrine/place_$(id)
