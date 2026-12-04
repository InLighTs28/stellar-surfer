# L'orbe frappee part comme un missile (en tant que l'orbe) : 1,6 bloc/tick sans ralentir, en ligne droite, jusqu'au
# premier bloc (orb/shot_tick). Elle reste ensuite la ou elle s'est plantee ; on ne peut la rappeler qu'en revenant a
# portee de manipulation (24 blocs, voir steer_*_m).
scoreboard players operation @s stlboy.dx = #lx stlboy.tmp
scoreboard players operation @s stlboy.dy = #ly stlboy.tmp
scoreboard players operation @s stlboy.dz = #lz stlboy.tmp
scoreboard players operation @s stlboy.dx *= #16 stlboy.const
scoreboard players operation @s stlboy.dy *= #16 stlboy.const
scoreboard players operation @s stlboy.dz *= #16 stlboy.const
scoreboard players operation @s stlboy.dx /= #10 stlboy.const
scoreboard players operation @s stlboy.dy /= #10 stlboy.const
scoreboard players operation @s stlboy.dz /= #10 stlboy.const
tag @s add stlboy_free
tag @s add stlboy_shot
execute if score @s stlboy.life matches ..100 run scoreboard players set @s stlboy.life 100
playsound stlboy:cosmic.whoosh player @a ~ ~ ~ 1.2 0.8
playsound stlboy:cosmic.beam_burst player @a ~ ~ ~ 0.5 1.0
execute if entity @s[tag=stlboy_orb_well] run playsound stlboy:cosmic.off player @a ~ ~ ~ 0.56 0.6
execute if entity @s[tag=stlboy_orb_nova] run playsound stlboy:cosmic.off player @a ~ ~ ~ 0.56 1.15
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:12,lifetime_variation:4,size:0.4f,size_variation:0.1f,end_size:0.0f,color:"#FFF4E8FF",end_color:"#9FE8FF00",friction:0.85f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 6)"} ~ ~0.5 ~ 0.3 0.3 0.3 0.2 12 force
