# Annonce l'Etoile du Firmament n° $(n) (titre au joueur, message a tous) ; macro : $(n) = numero
$title @s subtitle {"translate":"stlboy.firmament.sub","fallback":"Star $(n) of 12 — +1.5% cosmic damage","with":["$(n)"],"color":"gray"}
title @s title {"translate":"stlboy.firmament.title","fallback":"A star of your own","color":"gold"}
$tellraw @a ["",{"text":"✦ ","color":"gold"},{"selector":"@s","color":"gold"},{"translate":"stlboy.firmament.chat","fallback":" lit star $(n) of the Firmament.","with":["$(n)"],"color":"gray"}]
