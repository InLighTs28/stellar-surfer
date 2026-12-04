# Orbe tiree (en tant que l'orbe) : vol de missile, 4 sous-pas par tick pour ne jamais traverser un mur fin
function stlboy:orb/shot_move
execute if entity @s[tag=stlboy_shot] at @s run particle apoli:custom{texture:"stlboy:textures/particle/wisp.png",lifetime:10,lifetime_variation:3,size:0.3f,size_variation:0.08f,end_size:0.0f,color:"#F4F8FFCC",end_color:"#B07CFF00",friction:0.9f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 6)"} ~ ~ ~ 0.15 0.15 0.15 0.01 4 force
scoreboard players remove @s stlboy.life 1
execute if score @s stlboy.life matches ..0 run function stlboy:orb/expire
execute if entity @s[tag=stlboy_ofx_has] at @s run function stlboy:ofx/follow
