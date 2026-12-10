# Realigner les etoiles (en tant que le joueur) : 1 = afficher le prix, 2 = payer et remettre l'arbre a zero (points rendus)
execute if score @s stlboy.respec matches 1 run function stlboy:respec/ask
execute if score @s stlboy.respec matches 2 run function stlboy:respec/do
scoreboard players set @s stlboy.respec 0
