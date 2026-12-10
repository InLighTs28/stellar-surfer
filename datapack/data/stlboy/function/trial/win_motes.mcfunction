# Victoire La Faim : memoire, 90 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"Nothing she lost is lost any more.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“Hunger is only love with nowhere to go. You gave it a place.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"motes"}
# 1.2.8 : le point de competence est deja donne par trial/give (une seule fois) ; ce 2e point faisait doublon
function stlboy:trial/dust {n:90}
function stlboy:reward/offer {g:6,d:90}
