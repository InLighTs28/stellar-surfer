# #lk = 0 si l'offrande (ou les dix Memoires) du rang #rk n'est pas encore faite, 1 sinon (en tant que le joueur)
scoreboard players set #lk stlboy.tmp 1
execute if score #rk stlboy.tmp matches 2 store result score #lk stlboy.tmp run resource get @s stlboy:stardust_lock_3
execute if score #rk stlboy.tmp matches 4 store result score #lk stlboy.tmp run resource get @s stlboy:stardust_lock_5
execute if score #rk stlboy.tmp matches 5 store result score #lk stlboy.tmp run resource get @s stlboy:stardust_lock_6
execute if score #rk stlboy.tmp matches 6 store result score #lk stlboy.tmp run resource get @s stlboy:stardust_lock_7
execute if score #rk stlboy.tmp matches 9 store result score #lk stlboy.tmp run resource get @s stlboy:stardust_lock_10
