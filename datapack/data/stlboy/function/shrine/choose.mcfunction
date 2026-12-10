# Choisit l'epreuve du prochain sanctuaire -> storage stlboy:shr id ; renvoie 1 si une epreuve est disponible (en tant que le Surfer)
# 1.2.8 : ordre libre. D'abord l'epreuve visee dans le Journal (stlboy.tpref), sinon l'ordre conseille.
execute if score @s stlboy.tpref matches 1 if function stlboy:shrine/e1 run return run function stlboy:shrine/set {id:"ring"}
execute if score @s stlboy.tpref matches 2 if function stlboy:shrine/e2 run return run function stlboy:shrine/set {id:"meteor"}
execute if score @s stlboy.tpref matches 5 if function stlboy:shrine/e5 run return run function stlboy:shrine/set {id:"const"}
execute if score @s stlboy.tpref matches 6 if function stlboy:shrine/e6 run return run function stlboy:shrine/set {id:"motes"}
execute if score @s stlboy.tpref matches 3 if function stlboy:shrine/e3 run return run function stlboy:shrine/set {id:"echo"}
execute if score @s stlboy.tpref matches 7 if function stlboy:shrine/e7 run return run function stlboy:shrine/set {id:"mirror"}
execute if score @s stlboy.tpref matches 4 if function stlboy:shrine/e4 run return run function stlboy:shrine/set {id:"horizon"}
execute if function stlboy:shrine/e1 run return run function stlboy:shrine/set {id:"ring"}
execute if function stlboy:shrine/e2 run return run function stlboy:shrine/set {id:"meteor"}
execute if function stlboy:shrine/e5 run return run function stlboy:shrine/set {id:"const"}
execute if function stlboy:shrine/e6 run return run function stlboy:shrine/set {id:"motes"}
execute if function stlboy:shrine/e3 run return run function stlboy:shrine/set {id:"echo"}
execute if function stlboy:shrine/e7 run return run function stlboy:shrine/set {id:"mirror"}
execute if function stlboy:shrine/e4 run return run function stlboy:shrine/set {id:"horizon"}
return 0
