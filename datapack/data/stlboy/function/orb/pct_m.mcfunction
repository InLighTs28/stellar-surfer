# Degats cosmiques d'une orbe sauf sur un allie (predicat stlboy:ally) (en tant que la cible) ; macro : $(pct)
$execute unless entity @s[predicate=stlboy:ally] run function stlboy:cosmic/hit {cd:$(pct)}
