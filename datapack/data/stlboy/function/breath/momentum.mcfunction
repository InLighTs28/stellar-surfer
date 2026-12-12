# Elan du Souffle stellaire : le combat recompense le mouvement (en tant que le joueur, a chaque pulsation = 0,25 s).
# Deplacement reel |dx|+|dy|+|dz| depuis la pulsation precedente (position du serveur, en mm) -> #mv :
#   3 = rapide (>= 1,5 bloc) : +0,1 degat par pulsation   2 = en mouvement (>= 0,5 bloc) : normal (et x1,5 en vol)
#   1 = immobile depuis moins d'1 s : degats / 2, pas de bonus de vol   0 = immobile depuis 1 s : le rayon ne blesse plus
execute store result score #px stlboy.tmp run data get entity @s Pos[0] 1000
execute store result score #py stlboy.tmp run data get entity @s Pos[1] 1000
execute store result score #pz stlboy.tmp run data get entity @s Pos[2] 1000
execute store result score #gt stlboy.tmp run time query gametime
scoreboard players set #mv stlboy.tmp 2
scoreboard players set #mvf stlboy.tmp 0
# premiere pulsation d'un tir (ou longue pause) : on memorise ; lance en plein surf rapide = pulsation rapide + bonus (breath/momentum_first)
scoreboard players operation #gap stlboy.tmp = #gt stlboy.tmp
scoreboard players operation #gap stlboy.tmp -= @s stlboy.mvt
execute unless score @s stlboy.mvt matches -2147483648.. run scoreboard players set #gap stlboy.tmp 99
execute unless score #gap stlboy.tmp matches ..10 run scoreboard players set @s stlboy.still 0
execute unless score #gap stlboy.tmp matches ..10 run function stlboy:breath/momentum_first
execute unless score #gap stlboy.tmp matches ..10 run return run function stlboy:breath/momentum_store
scoreboard players operation #dx stlboy.tmp = #px stlboy.tmp
scoreboard players operation #dx stlboy.tmp -= @s stlboy.mvx
scoreboard players operation #dy stlboy.tmp = #py stlboy.tmp
scoreboard players operation #dy stlboy.tmp -= @s stlboy.mvy
scoreboard players operation #dz stlboy.tmp = #pz stlboy.tmp
scoreboard players operation #dz stlboy.tmp -= @s stlboy.mvz
execute if score #dx stlboy.tmp matches ..-1 run scoreboard players operation #dx stlboy.tmp *= #cm1 stlboy.const
execute if score #dy stlboy.tmp matches ..-1 run scoreboard players operation #dy stlboy.tmp *= #cm1 stlboy.const
execute if score #dz stlboy.tmp matches ..-1 run scoreboard players operation #dz stlboy.tmp *= #cm1 stlboy.const
scoreboard players operation #dx stlboy.tmp += #dy stlboy.tmp
scoreboard players operation #dx stlboy.tmp += #dz stlboy.tmp
# teleportation (Distance infinie, ender pearl...) : ce n'est pas de l'elan
execute if score #dx stlboy.tmp matches 8001.. run scoreboard players set #dx stlboy.tmp 500
execute if score #dx stlboy.tmp matches 1500.. run scoreboard players set #mv stlboy.tmp 3
execute if score #dx stlboy.tmp matches ..499 run scoreboard players add @s stlboy.still 1
execute if score #dx stlboy.tmp matches 500.. run scoreboard players set @s stlboy.still 0
execute if score @s stlboy.still matches 1.. run scoreboard players set #mv stlboy.tmp 1
execute if score @s stlboy.still matches 4.. run scoreboard players set #mv stlboy.tmp 0
execute if score @s stlboy.still matches 4 run title @s actionbar {"translate":"stlboy.breath.still","fallback":"✦ A still star fades: move to keep the beam alive ✦","color":"gray"}
execute if score @s stlboy.still matches 4 run playsound stlboy:cosmic.off player @s ~ ~ ~ 0.3 0.8
function stlboy:breath/momentum_store
