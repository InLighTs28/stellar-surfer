# Victoire Meteores : memoire, 60 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"You walked through the birth of a sun.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“Fire is only light that learned to be brave.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"meteor"}
# 1.2.8 : le point de competence est deja donne par trial/give (une seule fois) ; ce 2e point faisait doublon
function stlboy:trial/dust {n:60}
function stlboy:reward/offer {g:2,d:60}
