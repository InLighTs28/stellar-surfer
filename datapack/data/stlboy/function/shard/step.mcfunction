# Un pas d'eclat (en tant que l'eclat, a sa position) : 1,1 bloc par tick, tete chercheuse sur 5 blocs devant lui ;
# si un bloc le separe de sa cible, il contourne (shard/seek_move) dans la limite de sa duree de vie (26 ticks)
scoreboard players remove @s stlboy.life 1
execute if score @s stlboy.life matches ..0 run return run function stlboy:shard/fizzle
# (tes propres orbes ne sont jamais visees ni touchees ; celles des autres Surfers oui)
# cible : d'abord un ennemi connu devant, sinon toute creature vivante non pacifique proche
execute positioned ^ ^ ^4 as @e[type=#stlboy:shard_prey,predicate=!stlboy:ally,type=!#stlboy:friendly,predicate=!stlboy:owned,distance=..7,sort=nearest,limit=1] run tag @s add stlboy_shard_t
execute unless entity @e[tag=stlboy_shard_t,limit=1] positioned ^ ^ ^4 as @e[type=!#stlboy:shard_ignore,type=!#stlboy:shard_peaceful,predicate=!stlboy:owner,predicate=!stlboy:ally,type=!#stlboy:friendly,predicate=!stlboy:owned,distance=..7,sort=nearest] if data entity @s Health unless entity @e[tag=stlboy_shard_t,limit=1] run tag @s add stlboy_shard_t
execute if entity @e[tag=stlboy_shard_t,limit=1] facing entity @e[tag=stlboy_shard_t,limit=1] eyes run tp @s ~ ~ ~ ~ ~
execute if entity @e[tag=stlboy_shard_t,limit=1] at @s run function stlboy:shard/seek_move
execute unless entity @e[tag=stlboy_shard_t,limit=1] run tp @s ^ ^ ^1.1
tag @e[tag=stlboy_shard_t] remove stlboy_shard_t
execute at @s run particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:20,lifetime_variation:5,size:0.14f,size_variation:0.042f,end_size:0.0f,color:"#F4F8FFFF",end_color:"#B07CFF00",friction:0.92f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 3)"} ~ ~ ~ 0 0 0 0 1
scoreboard players set #sh stlboy.tmp 0
execute at @s positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#stlboy:shard_ignore,predicate=!stlboy:owner,predicate=!stlboy:ally,type=!#stlboy:friendly,predicate=!stlboy:owned] if data entity @s Health if score #sh stlboy.tmp matches 0 run function stlboy:shard/hit
execute at @s positioned ^ ^ ^-0.55 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#stlboy:shard_ignore,predicate=!stlboy:owner,predicate=!stlboy:ally,type=!#stlboy:friendly,predicate=!stlboy:owned] if data entity @s Health if score #sh stlboy.tmp matches 0 run function stlboy:shard/hit
execute if score #sh stlboy.tmp matches 1 at @s run return run function stlboy:shard/burst
execute at @s unless block ~ ~ ~ #stlboy:orb_passable run function stlboy:shard/fizzle
