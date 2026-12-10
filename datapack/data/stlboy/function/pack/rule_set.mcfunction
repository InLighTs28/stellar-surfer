# La gamerule stlboy:sky_tier a change : la recopie dans #rt stlboy.pack puis recalcule le palier du pack ; macro : $(t) = palier (-1 = auto)
$scoreboard players set #rt stlboy.pack $(t)
function stlboy:pack/compute
