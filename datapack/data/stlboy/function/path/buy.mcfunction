# (macro) s = id du skill, n = numero de l'etoile dans l'ecran. Memes verifications que l'ecran Apoli.
scoreboard players set #ok stlboy.tmp 0
$execute store success score #ok stlboy.tmp run apoli:skill_tree buy @s stlboy:$(s)
$execute if score #ok stlboy.tmp matches 1 run resource set @s stlboy:path_gui_bn $(n)
execute if score #ok stlboy.tmp matches 1 run resource set @s stlboy:path_gui_burst 0
execute if score #ok stlboy.tmp matches 1 run playsound stlboy:cosmic.on player @s ~ ~ ~ 0.6 1.0
execute if score #ok stlboy.tmp matches 1 run playsound stlboy:cosmic.rankup player @s ~ ~ ~ 0.35 1.4
execute unless score #ok stlboy.tmp matches 1 run function stlboy:path/deny
function stlboy:path/points
