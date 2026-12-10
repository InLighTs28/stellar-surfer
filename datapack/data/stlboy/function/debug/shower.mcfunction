# Test : force (ou arrete) une pluie d'etoiles filantes pour le joueur, quelle que soit la date
execute if entity @s[tag=stlboy_shower_force] run return run tag @s remove stlboy_shower_force
tag @s add stlboy_shower_force
