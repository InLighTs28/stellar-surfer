# Clic gauche maintenu, main vide, sans viser de bloc (en tant que le Surfer, chaque tick) :
# 10 ticks de canalisation (lumiere qui se rassemble dans la main), puis un eclat toutes les 6 ticks tant que le clic
# est tenu et qu'il reste des eclats. Le tir lui-meme est l'action "cast" du pouvoir (meme cout, meme epuisement).
resource change @s stlboy:shard_chan 1
execute store result score #ch stlboy.tmp run resource get @s stlboy:shard_chan
execute if score #ch stlboy.tmp matches ..9 anchored eyes positioned ^-0.35 ^-0.3 ^0.6 run function stlboy:shard/chan_fx
execute if score #ch stlboy.tmp matches 10 run resource set @s stlboy:shard_rate 0
execute if score #ch stlboy.tmp matches 10.. run resource change @s stlboy:shard_rate -1
execute if score #ch stlboy.tmp matches 10.. store result score #rt stlboy.tmp run resource get @s stlboy:shard_rate
execute if score #ch stlboy.tmp matches 10.. if score #rt stlboy.tmp matches ..0 run resource set @s stlboy:shard_fire 1
execute if score #ch stlboy.tmp matches 10.. if score #rt stlboy.tmp matches ..0 run resource set @s stlboy:shard_rate 6
