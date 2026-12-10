# Dragon de l'End tue : memoire 'dragon', point de competence, etoile du Nether et souffle du dragon (advancement chronicle/dragon, en tant que le joueur)
execute unless entity @s[tag=stlboy_surfer] run return 0
function stlboy:trial/give {id:"dragon"}
function stlboy:skills/point
function stlboy:trial/gift {item:"minecraft:nether_star",n:1,name:"Nether Star"}
function stlboy:trial/gift {item:"minecraft:dragon_breath",n:1,name:"Dragon's Breath"}
