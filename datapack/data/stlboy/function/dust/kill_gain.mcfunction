# Poussiere d'un ennemi tue (en tant que le joueur, macro n = PV max / 10, voir dust/kill_hp)
# Plafond anti-ferme : environ 20 par minute, seulement pour les monstres de 40 PV ou moins (n <= 4) ; les gros kills passent toujours
execute if entity @s[tag=stlboy_sk_siphon] run effect give @s minecraft:regeneration 3 1 true
execute store result score #now stlboy.tmp run time query gametime
scoreboard players operation #el stlboy.tmp = #now stlboy.tmp
scoreboard players operation #el stlboy.tmp -= @s stlboy.kstart
execute if score #el stlboy.tmp matches 1200.. run scoreboard players set @s stlboy.kwin 0
execute if score #el stlboy.tmp matches 1200.. run scoreboard players operation @s stlboy.kstart = #now stlboy.tmp
$scoreboard players set #kn stlboy.tmp $(n)
execute if score #kn stlboy.tmp matches ..4 if score @s stlboy.kwin matches 20.. run return run title @s actionbar {"text":"✦ The stars are sated for now ✦","color":"gray"}
$execute if score #kn stlboy.tmp matches ..4 run scoreboard players add @s stlboy.kwin $(n)
$resource change @s stlboy:stardust_gain $(n)
$function stlboy:pack/dust {n:$(n)}
execute if entity @s[tag=stlboy_sk_scholar] run resource change @s stlboy:stardust_gain 1
execute if entity @s[tag=stlboy_t_motes] run resource change @s stlboy:stardust_gain 1
# 1.2.8 affinites de classe (hors plafond, comme Scholar) : chaque classe gagne sa poussiere autrement
execute if entity @s[tag=stlboy_cls_sun] if predicate stlboy:day run resource change @s stlboy:stardust_gain 1
execute if entity @s[tag=stlboy_cls_betelgeuse] if score #kn stlboy.tmp matches 4.. run resource change @s stlboy:stardust_gain 2
execute if entity @s[tag=stlboy_cls_aurora] if entity @a[distance=0.1..16,gamemode=!spectator] run resource change @s stlboy:stardust_gain 1
# 1.2.8 pluie d'etoiles filantes reelle : +1 la nuit (hors plafond)
execute if entity @s[tag=stlboy_shower] unless predicate stlboy:day run resource change @s stlboy:stardust_gain 1
# 1.2.8 compat Enhanced Celestials 2 : nuits de lune speciale (+1, Lune de sang +2), hors plafond
execute if predicate stlboy:lunar_event run resource change @s stlboy:stardust_gain 1
execute if predicate stlboy:blood_moon run resource change @s stlboy:stardust_gain 1
# 1.2.8 compat Ad Astra / Stellaris : loin de la Terre, chaque kill rapporte +1 (hors plafond)
execute if predicate stlboy:in_space run resource change @s stlboy:stardust_gain 1
$title @s actionbar {"text":"✦ +$(n) Stardust ✦","color":"light_purple"}
