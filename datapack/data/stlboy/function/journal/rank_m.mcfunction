# Ligne 'Rang N — nom du rang' du Journal en chat ; macro : $(r) = rang
$tellraw @s ["",{"text":"  ","color":"gray"},{"translate":"stlboy.journal.rank","fallback":"Rank","color":"light_purple"},{"text":" $(r) — ","color":"light_purple"},{"translate":"stlboy.rank.$(r)","fallback":"?","color":"gold","bold":true}]
