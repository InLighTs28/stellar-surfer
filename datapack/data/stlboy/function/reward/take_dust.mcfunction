# Bouton "Lumiere" (en tant que le Surfer) : la Poussiere de l'epreuve, une seconde fois
execute store result storage stlboy:tmp rw.n int 1 run resource get @s stlboy:reward_dust
execute store result score #rg stlboy.tmp run resource get @s stlboy:reward_gift
execute if score #rg stlboy.tmp matches ..0 run return 0
function stlboy:trial/dust with storage stlboy:tmp rw
playsound stlboy:cosmic.triumph player @s ~ ~ ~ 0.5 1.3
function stlboy:reward/clear
