# Vise-t-on un bloc a portee de main (4,5 blocs) ? (en tant que le Surfer, chaque tick)
# Oui = clic gauche / droit gardent leur role vanilla (miner, ouvrir une porte...) ; non = les clics maintenus tirent.
execute anchored eyes unless block ^ ^ ^0.5 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^1 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^1.5 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^2 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^2.5 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^3 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^3.5 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^4 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
execute anchored eyes unless block ^ ^ ^4.5 #stlboy:aim_pass run return run resource set @s stlboy:shard_aim_block 1
resource set @s stlboy:shard_aim_block 0
