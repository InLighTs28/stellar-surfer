# Prix du realignement : 25 % de la barre de Poussiere du rang $(r) (en tant que le joueur) ; macro : $(r) = rang
$execute store result score #t stlboy.tmp run resource get @s stlboy:stardust_tier_$(r)
scoreboard players operation #l stlboy.tmp = #t stlboy.tmp
scoreboard players operation #l stlboy.tmp /= #4 stlboy.const
execute if score #l stlboy.tmp matches ..0 run return 0
scoreboard players operation #l stlboy.tmp *= #-1 stlboy.const
execute store result storage stlboy:death l int 1 run scoreboard players get #l stlboy.tmp
function stlboy:death/lose_m2 with storage stlboy:death
