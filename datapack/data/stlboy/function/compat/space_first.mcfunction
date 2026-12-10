# 1.2.8 compat Ad Astra / Stellaris : premier pas d'un Surfer hors de la Terre (en tant que le joueur, une fois)
execute unless entity @s[tag=stlboy_surfer] run return 0
title @s subtitle [{"translate":"stlboy.space.sub","fallback":"The void remembers you. You breathe it like home.","color":"gray"}]
title @s title [{"translate":"stlboy.space.title","fallback":"Home, at last","color":"light_purple"}]
function stlboy:trial/dust {n:60}
playsound stlboy:cosmic.triumph player @s ~ ~ ~ 0.5 1.1
