# Victoire Constellations : memoire, 90 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"You wrote her name in the sky, four times.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“That is how I used to speak. In light, in patterns, in endings.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"constellation"}
# 1.2.8 : le point de competence est deja donne par trial/give (une seule fois) ; ce 2e point faisait doublon
function stlboy:trial/dust {n:90}
function stlboy:reward/offer {g:5,d:90}
