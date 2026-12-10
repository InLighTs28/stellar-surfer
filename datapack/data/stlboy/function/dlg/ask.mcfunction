# Sanctuaire touche, conditions remplies (en tant que le Surfer, a la position du sanctuaire) : le dialogue demande avant de lancer
# t = numero d'epreuve (stlboy.tr). Gamerule stlboy:altar_dialogs a false (#dlg 0) -> l'epreuve demarre tout de suite, comme avant.
$scoreboard players set @s stlboy.tq $(t)
execute if score #dlg stlboy.pack matches 0 run return run function stlboy:dlg/launch
tag @s add stlboy_dlg_altar
playsound stlboy:cosmic.awaken player @s ~ ~ ~ 0.35 0.9
