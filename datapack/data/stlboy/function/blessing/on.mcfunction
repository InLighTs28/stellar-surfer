# Debut de la Benediction stellaire : ce joueur est epargne par les degats cosmiques de son Surfer (en tant que le joueur)
tag @s add stlboy_blessed
title @s actionbar {"translate":"stlboy.blessing.on","fallback":"✦ Star Blessing ✦ its Surfer's light spares you","color":"aqua"}
playsound stlboy:cosmic.ring player @a ~ ~ ~ 0.56 1.15
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:20,lifetime_variation:5,size:0.14f,size_variation:0.042f,end_size:0.0f,color:"#F4F8FFFF",end_color:"#B07CFF00",friction:0.92f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 3)"} ~ ~1 ~ 0.3 0.6 0.3 0.1 25
