# Inflige au mob vise les degats du rayon (#pd en dixiemes de coeur) via cosmic/hit (en tant que la cible)
execute store result storage stlboy:tmp cd double 0.1 run scoreboard players get #pd stlboy.tmp
function stlboy:cosmic/hit with storage stlboy:tmp
