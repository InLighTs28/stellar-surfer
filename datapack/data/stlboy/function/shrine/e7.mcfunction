# Epreuve 7 (mirror) ouverte pour ce Surfer ? (1.2.8 : ordre libre des le Rang 1)
execute if entity @s[tag=stlboy_t_mirror] run return 0
execute unless entity @s[tag=stlboy_sk_nova] run return 0
execute store result score #ek stlboy.tmp run resource get @s stlboy:stardust_rank
execute if score #ek stlboy.tmp matches ..0 run return 0
return 1
