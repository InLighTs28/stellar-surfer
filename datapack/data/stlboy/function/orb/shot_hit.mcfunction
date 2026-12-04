# Le missile percute un bloc (en tant que l'orbe / le marqueur) : recule d'un sous-pas et se plante la
scoreboard players operation @s stlboy.ox -= #qx stlboy.tmp
scoreboard players operation @s stlboy.oy -= #qy stlboy.tmp
scoreboard players operation @s stlboy.oz -= #qz stlboy.tmp
function stlboy:orb/move
scoreboard players set @s stlboy.dx 0
scoreboard players set @s stlboy.dy 0
scoreboard players set @s stlboy.dz 0
tag @s remove stlboy_shot
playsound stlboy:cosmic.nova player @a ~ ~ ~ 1.4 1.1
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:14,lifetime_variation:4,size:0.3f,size_variation:0.1f,end_size:0.0f,color:"#FFF4E8FF",end_color:"#B07CFF00",friction:0.85f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 6)"} ~ ~ ~ 0.3 0.3 0.3 0.3 24 force
