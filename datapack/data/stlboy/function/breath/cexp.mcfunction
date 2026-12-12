# Vie des etoiles d'une cible (en tant que la cible, chaque tick, #own = son Surfer) : 5 s apres le dernier coup, elles s'eteignent
scoreboard players remove @s stlboy.cexp 1
execute if score @s stlboy.cexp matches ..0 run function stlboy:breath/lose
