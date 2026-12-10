# Memorise la position (#px,#py,#pz) et le tick du dernier choc de surf (en tant que le joueur)
scoreboard players operation @s stlboy.bqx = #px stlboy.tmp
scoreboard players operation @s stlboy.bqy = #py stlboy.tmp
scoreboard players operation @s stlboy.bqz = #pz stlboy.tmp
scoreboard players add #gt stlboy.tmp 1
scoreboard players operation @s stlboy.blast = #gt stlboy.tmp
