# Un sous-pas d'une orbe tiree : avance de (#qx,#qy,#qz), s'arrete au premier bloc plein (en tant que l'orbe)
execute unless entity @s[tag=stlboy_shot] run return 0
scoreboard players operation @s stlboy.ox += #qx stlboy.tmp
scoreboard players operation @s stlboy.oy += #qy stlboy.tmp
scoreboard players operation @s stlboy.oz += #qz stlboy.tmp
function stlboy:orb/move
execute at @s unless block ~ ~ ~ #stlboy:orb_passable run function stlboy:orb/shot_hit
