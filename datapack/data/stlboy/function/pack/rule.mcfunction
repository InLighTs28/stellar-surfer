# Gamerule stlboy:sky_tier (-1 = detection automatique, 0 a 3 = palier force), lue toutes les 5 s
$execute unless score #rt stlboy.pack matches $(t) run function stlboy:pack/rule_set {t:$(t)}
