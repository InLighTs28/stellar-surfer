# Guide (1.2.8), avant les epreuves : points de competence a depenser (12), offrande prete (13). Renvoie 1 si une etape est posee.
execute store result score #sp stlboy.tmp run apoli:skill_tree points get @s stlboy:stellar
execute store result storage stlboy:jn sp int 1 run scoreboard players get #sp stlboy.tmp
function stlboy:journal/sp_m with storage stlboy:jn
execute if score #sp stlboy.tmp matches 1.. run return run scoreboard players set @s stlboy.jn 12
function stlboy:journal/lock
execute unless score #lk stlboy.tmp matches 0 run return 0
execute if score #rk stlboy.tmp matches 2 if entity @s[tag=stlboy_t_ring,tag=stlboy_t_meteor] run return run scoreboard players set @s stlboy.jn 13
execute if score #rk stlboy.tmp matches 4 if entity @s[tag=stlboy_t_constellation,tag=stlboy_t_motes,tag=stlboy_t_echo] run return run scoreboard players set @s stlboy.jn 13
execute if score #rk stlboy.tmp matches 5 if entity @s[tag=stlboy_t_mirror,tag=stlboy_t_wither] run return run scoreboard players set @s stlboy.jn 13
execute if score #rk stlboy.tmp matches 6 if entity @s[tag=stlboy_t_horizon,tag=stlboy_t_dragon] run return run scoreboard players set @s stlboy.jn 13
return 0
