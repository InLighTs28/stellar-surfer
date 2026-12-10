# Une marche du selecteur (en tant que le Surfer) : 7 essais au plus
scoreboard players add #ci stlboy.tmp 1
execute if score #ci stlboy.tmp matches 8.. run return 0
scoreboard players operation #cur stlboy.tmp += #cd stlboy.tmp
execute if score #cur stlboy.tmp matches 8.. run scoreboard players set #cur stlboy.tmp 1
execute if score #cur stlboy.tmp matches ..0 run scoreboard players set #cur stlboy.tmp 7
execute if score #cur stlboy.tmp matches 1 if function stlboy:shrine/e1 run return run scoreboard players set @s stlboy.tpref 1
execute if score #cur stlboy.tmp matches 2 if function stlboy:shrine/e2 run return run scoreboard players set @s stlboy.tpref 2
execute if score #cur stlboy.tmp matches 3 if function stlboy:shrine/e3 run return run scoreboard players set @s stlboy.tpref 3
execute if score #cur stlboy.tmp matches 4 if function stlboy:shrine/e4 run return run scoreboard players set @s stlboy.tpref 4
execute if score #cur stlboy.tmp matches 5 if function stlboy:shrine/e5 run return run scoreboard players set @s stlboy.tpref 5
execute if score #cur stlboy.tmp matches 6 if function stlboy:shrine/e6 run return run scoreboard players set @s stlboy.tpref 6
execute if score #cur stlboy.tmp matches 7 if function stlboy:shrine/e7 run return run scoreboard players set @s stlboy.tpref 7
function stlboy:shrine/cycle_step
