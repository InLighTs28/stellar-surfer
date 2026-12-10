# Fleches du Journal (macro d = 1 ou -1, en tant que le Surfer) : vise l'epreuve ouverte suivante / precedente
$scoreboard players set #cd stlboy.tmp $(d)
scoreboard players operation #cur stlboy.tmp = @s stlboy.jn
execute unless score #cur stlboy.tmp matches 1..7 run scoreboard players set #cur stlboy.tmp 1
scoreboard players set #ci stlboy.tmp 0
function stlboy:shrine/cycle_step
playsound stlboy:cosmic.select player @s ~ ~ ~ 0.4 1.3
function stlboy:journal/step
