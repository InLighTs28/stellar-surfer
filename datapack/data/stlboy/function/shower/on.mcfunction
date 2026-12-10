# Pluie d'etoiles filantes reelle en cours (en tant que le Surfer, toutes les 5 s) : annonce une seule fois par pluie
execute if entity @s[tag=stlboy_shower] run return 0
tag @s add stlboy_shower
tellraw @s ["",{"text":"☄ ","color":"#FFD27A"},{"translate":"stlboy.shower.start","fallback":"A meteor shower crosses the real sky: tonight, every kill after dark gives +1 Stardust.","color":"#FFD27A"}]
playsound stlboy:cosmic.awaken player @s ~ ~ ~ 0.4 1.4
