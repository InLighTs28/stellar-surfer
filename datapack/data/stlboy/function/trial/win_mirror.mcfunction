# Victoire Miroir : memoire, 160 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"Every blow you were dealt, you returned brighter.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“There. You are not a wall, not a blade — you are a mirror. That is what a star is, in the end.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"mirror"}
# 1.2.8 : le point de competence est deja donne par trial/give (une seule fois) ; ce 2e point faisait doublon
function stlboy:trial/dust {n:160}
function stlboy:reward/offer {g:7,d:160}
