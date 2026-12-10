# Construit le Sanctuaire de la Course d'anneaux ici : arche, faisceau, zone cliquable, anneau flottant, nom
function stlboy:shrine/arch_ring
function stlboy:shrine/beam
summon minecraft:interaction ~ ~ ~ {width:1.6f,height:2.6f,response:1b,Tags:["stlboy_shrine","stlboy_shr_ring","stlboy_shr_new"]}
summon minecraft:item_display ~ ~1.7 ~ {billboard:"center",item:{id:"minecraft:echo_shard",count:1,components:{"minecraft:custom_model_data":7201}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.3f,1.3f,1.3f]},Tags:["stlboy_shrine","stlboy_shr_ring","stlboy_shr_new"]}
summon minecraft:text_display ~ ~2.9 ~ {billboard:"center",background:0,text:{translate:"stlboy.shrine.ring",fallback:"Shrine of the Ring Run",color:"aqua"},Tags:["stlboy_shrine","stlboy_shr_ring","stlboy_shr_new"]}
function stlboy:shrine/announce
