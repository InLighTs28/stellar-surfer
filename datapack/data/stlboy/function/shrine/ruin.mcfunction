# Le souvenir est restaure : le sanctuaire s'eteint
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:20,lifetime_variation:5,size:0.14f,size_variation:0.042f,end_size:0.0f,color:"#F4F8FFFF",end_color:"#B07CFF00",friction:0.92f,gravity:0.0f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 3)"} ~ ~1.5 ~ 0.5 0.8 0.5 0.15 40
playsound stlboy:cosmic.off player @a[distance=..40] ~ ~ ~ 0.56 1.05
setblock ~ ~1 ~ minecraft:air
kill @e[tag=stlboy_shrine,distance=..4]
