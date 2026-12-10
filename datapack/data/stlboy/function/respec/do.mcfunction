# Paye et remet l'arbre a zero (en tant que le joueur)
execute unless entity @s[tag=stlboy_surfer] run return 0
execute if score @s stlboy.tr matches 1.. run return run title @s actionbar [{"text":"✦ ","color":"gray"},{"translate":"stlboy.respec.busy","fallback":"Not during a trial","color":"gray"}]
execute store result score #now stlboy.tmp run time query gametime
scoreboard players operation #el stlboy.tmp = #now stlboy.tmp
scoreboard players operation #el stlboy.tmp -= @s stlboy.rsp
execute if score @s stlboy.rsp matches 1.. if score #el stlboy.tmp matches ..23999 run return run title @s actionbar [{"text":"✦ ","color":"gray"},{"translate":"stlboy.respec.wait","fallback":"The stars need time to settle (20 min between realignments)","color":"gray"}]
# prix : un quart de la barre actuelle (comme la mort, x2,5), jamais le Rang
execute store result score #rk stlboy.tmp run resource get @s stlboy:stardust_rank
execute if score #rk stlboy.tmp matches ..9 store result storage stlboy:death r int 1 run scoreboard players get #rk stlboy.tmp
execute if score #rk stlboy.tmp matches ..9 run function stlboy:respec/pay_m with storage stlboy:death
execute if score #rk stlboy.tmp matches 10 run function stlboy:respec/pay10
scoreboard players operation @s stlboy.rsp = #now stlboy.tmp
apoli:skill_tree reset @s stlboy:stellar
playsound stlboy:cosmic.rankup player @s ~ ~ ~ 0.5 0.8
particle apoli:custom{texture:"stlboy:textures/particle/twinkle.png",lifetime:30,lifetime_variation:8,size:0.16f,size_variation:0.05f,end_size:0.0f,color:"#F4F8FFFF",end_color:"#B07CFF00",friction:0.92f,gravity:-0.004f,physics:false,emissive:true,blend:"translucent",easing:"ease_out_quad",roll:"rUni(0, 360)",roll_speed:"rNor(0, 3)"} ~ ~1 ~ 0.6 0.9 0.6 0.08 60
tellraw @s ["",{"text":"✦ ","color":"light_purple"},{"translate":"stlboy.respec.done","fallback":"The stars realign. Your Skill Points are yours to spend again.","color":"gray","italic":true}]
