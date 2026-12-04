# Eclat qui poursuit une cible (en tant que l'eclat, a sa position, deja tourne vers la cible) :
# tout droit si la voie est libre, sinon le premier detour libre (dessus, cotes, dessous, puis plus large).
# Pas de vrai pathfinding : il contourne un mur ou un arbre, il ne descend pas chercher une cible au fond d'une grotte.
execute if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1
execute rotated ~ ~-45 if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~-45 ~ if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~45 ~ if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~ ~45 if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~ ~-80 if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~-90 ~ if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~90 ~ if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~-45 ~-45 if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
execute rotated ~45 ~-45 if block ^ ^ ^0.55 #stlboy:orb_passable if block ^ ^ ^1.1 #stlboy:orb_passable run return run tp @s ^ ^ ^1.1 ~ ~
tp @s ^ ^ ^1.1
