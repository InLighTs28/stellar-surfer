# Bouton "Present" (en tant que le Surfer)
execute store result storage stlboy:tmp rw.g int 1 run resource get @s stlboy:reward_gift
execute if data storage stlboy:tmp rw{g:0} run return 0
function stlboy:reward/g_m with storage stlboy:tmp rw
function stlboy:reward/clear
