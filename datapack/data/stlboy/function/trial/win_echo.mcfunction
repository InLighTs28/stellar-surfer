# Victoire Siege d'echos : memoire, 140 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"The screams of a dead star fall quiet.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“Thank you. I did not want to be alone with them.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"echo"}
# 1.2.8 : le point de competence est deja donne par trial/give (une seule fois) ; ce 2e point faisait doublon
function stlboy:trial/dust {n:140}
function stlboy:reward/offer {g:3,d:140}
