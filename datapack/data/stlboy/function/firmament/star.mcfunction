# Une etoile du Firmament s'allume (en tant que le Surfer)
resource set @s stlboy:firmament_glow 0
resource change @s stlboy:firmament_stars 1
execute store result storage stlboy:tmp fm.n int 1 run resource get @s stlboy:firmament_stars
function stlboy:firmament/say with storage stlboy:tmp fm
playsound stlboy:cosmic.rankup player @a ~ ~ ~ 0.8 1.25
playsound stlboy:cosmic.chime player @s ~ ~ ~ 0.6 0.8
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:40,lifetime_variation:10,size:0.22f,size_variation:0.06f,end_size:0.0f,color:"#FFF4D8FF",end_color:"#9FB8FF00",friction:0.96f,gravity:-0.01f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 3)"} ~ ~1.2 ~ 0.6 1 0.6 0.25 70 force
