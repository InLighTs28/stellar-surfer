# Victoire Anneaux : memoire, 40 Poussieres, choix Present / Lumiere (en tant que le joueur)
function stlboy:trial/clean
title @s subtitle {"text":"The first memory of Aster returns.","color":"gray"}
title @s title {"text":"Memory restored","color":"gold"}
tellraw @s ["",{"text":"Aster  ","color":"gold"},{"text":"“There. That is how I flew. Remember it with your whole body.”","italic":true,"color":"gray"}]
function stlboy:trial/give {id:"ring"}
function stlboy:trial/dust {n:40}
function stlboy:reward/offer {g:1,d:40}
