# une seule collision par seconde (stlboy.bcd = gametime du dernier choc)
execute store result score #now stlboy.tmp run time query gametime
scoreboard players operation #now stlboy.tmp -= @s stlboy.bcd
execute if score #now stlboy.tmp matches 20.. run function stlboy:surf/crash
