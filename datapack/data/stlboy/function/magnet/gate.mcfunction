# 1.2.8 multi : l'aimant ne prend que ce qui est plus pres de toi que de tout autre joueur (en tant que l'objet ; #own = Surfer)
# (avant : un ami non-Surfer perdait ses objets et son butin de mort dans le rayon de l'aimant)
execute at @s as @p[gamemode=!spectator] unless entity @s[predicate=stlboy:owner] run return 0
function stlboy:magnet/vel
