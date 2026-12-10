# Donne un present d'Aster et l'annonce ; macro : $(item), $(n) = nombre, $(name) = nom affiche
$give @s $(item) $(n)
$tellraw @s ["",{"text":"✦ ","color":"gold"},{"text":"Aster leaves you a gift: ","color":"gray","italic":true},{"text":"$(n)× $(name)","color":"aqua"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.52 1.8
