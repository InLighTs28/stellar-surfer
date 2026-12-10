# Journal (1.2.8) : calcule la prochaine etape dans stlboy.jn avant d'ouvrir le menu (en tant que le joueur ; #own deja pose)
# 1-7 = epreuve a affronter (numerotation de stlboy.tr), 8 = Puits, 9 = Trou blanc, 10 = Poussiere, 11 = Firmament, 12 = points de competence, 13 = offrande prete, 14-16 = Memoire de boss (Wither, Dragon, Trou de ver)
execute store result score #rk stlboy.tmp run resource get @s stlboy:stardust_rank
scoreboard players set @s stlboy.jn 0
execute if function stlboy:journal/guide_pre run return 1
execute store result score #ok stlboy.tmp run function stlboy:shrine/choose
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"ring"} run scoreboard players set @s stlboy.jn 1
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"meteor"} run scoreboard players set @s stlboy.jn 2
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"echo"} run scoreboard players set @s stlboy.jn 3
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"horizon"} run scoreboard players set @s stlboy.jn 4
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"const"} run scoreboard players set @s stlboy.jn 5
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"motes"} run scoreboard players set @s stlboy.jn 6
execute if score #ok stlboy.tmp matches 1 if data storage stlboy:shr {id:"mirror"} run scoreboard players set @s stlboy.jn 7
execute if score @s stlboy.jn matches 1.. run return 1
execute if score #rk stlboy.tmp matches 1.. unless entity @s[tag=stlboy_sk_well] unless entity @s[tag=stlboy_t_motes] run return run scoreboard players set @s stlboy.jn 8
execute if score #rk stlboy.tmp matches 1.. unless entity @s[tag=stlboy_sk_nova] unless entity @s[tag=stlboy_t_mirror] run return run scoreboard players set @s stlboy.jn 9
execute if function stlboy:journal/guide_post run return 1
execute if score #rk stlboy.tmp matches ..9 run return run scoreboard players set @s stlboy.jn 10
scoreboard players set @s stlboy.jn 11
