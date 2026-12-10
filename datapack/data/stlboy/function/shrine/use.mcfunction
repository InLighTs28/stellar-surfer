# En tant que l'entite interaction, a sa position
tag @s add stlboy_shr_cur
# 1.2.8 multi : c'est le Surfer qui a CLIQUE qui touche le sanctuaire (avant : le plus proche, on pouvait voler l'epreuve d'un autre)
execute on target if entity @s[tag=stlboy_surfer,distance=..8] run function stlboy:shrine/touch
data remove entity @s interaction
tag @s remove stlboy_shr_cur
