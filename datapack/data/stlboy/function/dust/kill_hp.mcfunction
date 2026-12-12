# Poussiere d'un ennemi tue (en tant que le joueur) : n = PV max de la cible / 10, au moins 1, sans plafond par monstre
# (#khp est lu sur la cible par dust_sources.json kill, juste avant)
execute if score #khp stlboy.tmp matches ..0 run scoreboard players set #khp stlboy.tmp 1
execute store result storage stlboy:tmp kg.n int 1 run scoreboard players get #khp stlboy.tmp
function stlboy:dust/kill_gain with storage stlboy:tmp kg
