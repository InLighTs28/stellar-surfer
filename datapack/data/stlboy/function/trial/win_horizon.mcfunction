# Victoire Horizon : memoire, 180 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"You slipped the end of a star.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“You escaped what took me. Now go — finish what I began.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"horizon"}
# 1.2.8 : le point de competence est deja donne par trial/give (une seule fois) ; ce 2e point faisait doublon
function stlboy:trial/dust {n:180}
function stlboy:reward/offer {g:4,d:180}
