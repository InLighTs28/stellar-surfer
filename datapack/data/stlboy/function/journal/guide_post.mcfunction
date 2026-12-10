# Guide (1.2.8), apres les epreuves de sanctuaire : Memoire de boss qui bloque l'offrande (14 Wither, 15 Dragon, 16 Trou de ver).
function stlboy:journal/lock
execute unless score #lk stlboy.tmp matches 0 run return 0
execute if score #rk stlboy.tmp matches 5 unless entity @s[tag=stlboy_t_wither] run return run scoreboard players set @s stlboy.jn 14
execute if score #rk stlboy.tmp matches 9 unless entity @s[tag=stlboy_t_wither] run return run scoreboard players set @s stlboy.jn 14
execute if score #rk stlboy.tmp matches 6 unless entity @s[tag=stlboy_t_dragon] run return run scoreboard players set @s stlboy.jn 15
execute if score #rk stlboy.tmp matches 9 unless entity @s[tag=stlboy_t_dragon] run return run scoreboard players set @s stlboy.jn 15
execute if score #rk stlboy.tmp matches 9 unless entity @s[tag=stlboy_t_supernova] run return run scoreboard players set @s stlboy.jn 16
return 0
