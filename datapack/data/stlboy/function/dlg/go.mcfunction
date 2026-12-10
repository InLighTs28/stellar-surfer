# Bouton "Affronter l'epreuve" (en tant que le Surfer, a sa position)
execute if score @s stlboy.tr matches 1.. run return run title @s actionbar {"text":"✦ A trial is already underway ✦","color":"gray"}
execute unless entity @e[type=minecraft:interaction,tag=stlboy_shrine,distance=..8,limit=1] run return run title @s actionbar {"translate":"stlboy.dlg.far","fallback":"✦ You walked away from the shrine ✦","color":"gray"}
execute at @e[type=minecraft:interaction,tag=stlboy_shrine,distance=..8,sort=nearest,limit=1] run function stlboy:dlg/launch
