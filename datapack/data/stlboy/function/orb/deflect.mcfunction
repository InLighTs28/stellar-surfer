# Deflexion : un projectile entre dans le Trou blanc et repart d'ou il vient (plus vite avec la competence Deflexion) (en tant que le projectile)
# les tirs du Surfer lui-meme ne sont pas renvoyes
tag @s add stlboy_defl
execute on origin if entity @s[predicate=stlboy:owner] run return 0
execute store result score #mx stlboy.tmp run data get entity @s Motion[0] 1000
execute store result score #my stlboy.tmp run data get entity @s Motion[1] 1000
execute store result score #mz stlboy.tmp run data get entity @s Motion[2] 1000
execute unless entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] store result entity @s Motion[0] double -0.001 run scoreboard players get #mx stlboy.tmp
execute if entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] store result entity @s Motion[0] double -0.0013 run scoreboard players get #mx stlboy.tmp
execute unless entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] store result entity @s Motion[1] double -0.001 run scoreboard players get #my stlboy.tmp
execute if entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] store result entity @s Motion[1] double -0.0013 run scoreboard players get #my stlboy.tmp
execute unless entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] store result entity @s Motion[2] double -0.001 run scoreboard players get #mz stlboy.tmp
execute if entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] store result entity @s Motion[2] double -0.0013 run scoreboard players get #mz stlboy.tmp
# Coup etourdissant (competence) : le projectile renvoye t'appartient et touche son ancien tireur en ton nom
execute if entity @a[tag=stlboy_surfer,predicate=stlboy:owner,tag=stlboy_sk_stun,limit=1] run data modify entity @s Owner set from entity @a[tag=stlboy_surfer,predicate=stlboy:owner,limit=1] UUID
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:20,lifetime_variation:5,size:0.14f,size_variation:0.042f,end_size:0.0f,color:"#F4F8FFFF",end_color:"#B07CFF00",friction:0.92f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 3)"} ~ ~ ~ 0.1 0.1 0.1 0.12 8
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:4,lifetime_variation:1,size:1.4f,size_variation:0.42f,end_size:0.0f,color:"#FFFFFFFF",end_color:"#C9A6FF00",friction:0.92f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 0)"} ~ ~ ~ 0 0 0 0 1
playsound minecraft:item.shield.block neutral @a ~ ~ ~ 0.52 1.6
playsound stlboy:cosmic.resonate neutral @a ~ ~ ~ 0.35 1.23
