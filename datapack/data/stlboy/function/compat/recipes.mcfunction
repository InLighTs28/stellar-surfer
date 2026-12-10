# Focus et Orbit Ring dans le livre de recettes des Surfers, une seule fois, a partir du Rang 2 (Asteroid), quand les Focus s'eveillent.
# Si l'Orbit Ring n'est pas chargee (mod absent), seule sa ligne echoue, sans rien casser.
execute store result score #rk stlboy.tmp run resource get @s stlboy:stardust_rank
execute if score #rk stlboy.tmp matches ..1 run return 0
tag @s add stlboy_rcp_focus
recipe give @s stlboy:focus_nebula
recipe give @s stlboy:focus_sun
recipe give @s stlboy:focus_neptune
recipe give @s stlboy:focus_aurora
recipe give @s stlboy:focus_betelgeuse
recipe give @s stlboy:orbit_ring
tellraw @s {"translate":"stlboy.focus.awake","fallback":"✦ The Foci wake for you: their recipes are in your book ✦","color":"light_purple"}
