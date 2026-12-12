# Copie les points de competence de l'arbre stlboy:stellar dans la resource de l'ecran
execute store result score #sp stlboy.tmp run apoli:skill_tree points get @s stlboy:stellar
execute store result storage stlboy:path sp int 1 run scoreboard players get #sp stlboy.tmp
function stlboy:path/points_m with storage stlboy:path
